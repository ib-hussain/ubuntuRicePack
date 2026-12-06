#!/usr/bin/env bash
# Restore the repository's captured home-directory tree before any package or
# desktop configuration stage changes the target account.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=00-common.sh
source "$SCRIPT_DIR/00-common.sh"

readonly HOME_SOURCE="$REPO_ROOT/home-dir"

restore_home_directory() {
    local copied=""

    [[ -d "$HOME_SOURCE" ]] ||
        fail "Captured home-directory source is missing: $HOME_SOURCE"
    [[ -d "$TARGET_HOME" ]] ||
        fail "Target home directory is missing: $TARGET_HOME"

    # This is deliberately a merge/overwrite operation, not --delete. A rice
    # installation must not remove files the target user created separately.
    # Python is available on a supported Ubuntu installation before rsync is
    # installed, so this stage can genuinely run before the package stage.
    copied="$(
        run_root python3 - \
            "$HOME_SOURCE" \
            "$TARGET_HOME" \
            "$TARGET_USER" \
            "$TARGET_GROUP" <<'PY'
from __future__ import annotations

import os
import pwd
import grp
import shutil
import stat
import sys
from pathlib import Path

source = Path(sys.argv[1]).resolve()
target = Path(sys.argv[2]).resolve()
user = pwd.getpwnam(sys.argv[3])
group = grp.getgrnam(sys.argv[4])

if source == target or source in target.parents:
    raise SystemExit("refusing to copy a home source into itself")


def exists_or_link(path: Path) -> bool:
    return path.exists() or path.is_symlink()


def remove_existing(path: Path) -> None:
    if path.is_symlink() or path.is_file():
        path.unlink()
    elif path.is_dir():
        shutil.rmtree(path)


def set_owner_and_mode(path: Path, source_stat: os.stat_result, directory: bool) -> None:
    mode = stat.S_IMODE(source_stat.st_mode)
    mode |= stat.S_IRUSR | stat.S_IWUSR
    if directory:
        mode |= stat.S_IXUSR
    os.chown(path, user.pw_uid, group.gr_gid, follow_symlinks=False)
    if not path.is_symlink():
        os.chmod(path, mode, follow_symlinks=False)


copied = 0


def copy_entry(source_path: Path, target_path: Path) -> None:
    global copied
    source_stat = source_path.lstat()

    if source_path.is_symlink():
        if exists_or_link(target_path):
            remove_existing(target_path)
        target_path.symlink_to(os.readlink(source_path))
        os.lchown(target_path, user.pw_uid, group.gr_gid)
        copied += 1
        return

    if source_path.is_dir():
        if exists_or_link(target_path) and (target_path.is_symlink() or not target_path.is_dir()):
            remove_existing(target_path)
        target_path.mkdir(mode=stat.S_IMODE(source_stat.st_mode), exist_ok=True)
        set_owner_and_mode(target_path, source_stat, directory=True)
        for child in source_path.iterdir():
            copy_entry(child, target_path / child.name)
        return

    if not source_path.is_file():
        raise SystemExit(f"unsupported home-directory entry: {source_path}")
    if exists_or_link(target_path):
        remove_existing(target_path)
    shutil.copy2(source_path, target_path, follow_symlinks=False)
    set_owner_and_mode(target_path, source_stat, directory=False)
    copied += 1


for entry in source.iterdir():
    copy_entry(entry, target / entry.name)

print(copied)
PY
    )"

    log "Restored $copied captured home-directory file(s) from $HOME_SOURCE to $TARGET_HOME."
}

main() {
    require_regular_user
    require_ubuntu
    assert_repo_path "home-dir"
    restore_home_directory
}

if [[ "${RICE_SOURCE_ONLY:-0}" != "1" ]]; then
    main "$@"
fi
