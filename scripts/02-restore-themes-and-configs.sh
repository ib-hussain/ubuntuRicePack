#!/usr/bin/env bash
# Reconcile the few configuration details that are not represented directly by
# the captured home-directory tree. The complete user configuration itself is
# restored first by 00-restore-home-directory.sh.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=00-common.sh
source "$SCRIPT_DIR/00-common.sh"

INSTALL_MODE="${RICE_INSTALL_MODE:-auto}"
REPORT_FILE=""

usage() {
    cat <<'USAGE'
Usage: 02-restore-themes-and-configs.sh [--mode auto|desktop|wsl]

The captured home-dir/ tree is restored by the first installer stage. This
stage validates that copy, maintains the legacy ~/.themes compatibility link,
and installs the repository-owned Ptyxis palette.
USAGE
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --mode)
            INSTALL_MODE="${2:?Missing value for --mode}"
            shift 2
            ;;
        --help | -h)
            usage
            exit 0
            ;;
        *)
            fail "Unknown argument: $1"
            ;;
    esac
done

case "$INSTALL_MODE" in
    auto)
        if is_wsl; then
            INSTALL_MODE="wsl"
        else
            INSTALL_MODE="desktop"
        fi
        ;;
    normal | dual-boot)
        INSTALL_MODE="desktop"
        ;;
    desktop | wsl) ;;
    *)
        fail "Unsupported restore mode: $INSTALL_MODE"
        ;;
esac

report_path() {
    local label="$1"
    local path="$2"
    local required="${3:-no}"
    local state="missing"

    if [[ -L "$path" ]]; then
        state="symlink"
    elif [[ -d "$path" ]]; then
        state="directory"
    elif [[ -f "$path" ]]; then
        state="file"
    fi

    printf '%s\t%s\t%s\t%s\n' \
        "$label" "$path" "$required" "$state" >>"$REPORT_FILE"

    if [[ "$required" == "yes" && "$state" == "missing" ]]; then
        fail "Required copied home path is missing: $path"
    fi
}

ensure_legacy_theme_link() {
    local canonical="$TARGET_HOME/.local/share/themes"
    local legacy="$TARGET_HOME/.themes"

    [[ -d "$canonical" ]] ||
        fail "The copied home directory has no theme directory: $canonical"

    if [[ ! -e "$legacy" && ! -L "$legacy" ]]; then
        ln -s -- ".local/share/themes" "$legacy"
        log "Created compatibility theme link: $legacy -> .local/share/themes"
    elif [[ -L "$legacy" ]]; then
        log "Existing legacy theme symlink was preserved: $legacy"
    else
        warn "$legacy is a real directory and was preserved."
    fi
}

install_ptyxis_palette() {
    local source="$REPO_ROOT/configs/ptyxis/IB-Glass.palette"
    local destination="$TARGET_HOME/.local/share/org.gnome.Ptyxis/palettes/IB-Glass.palette"
    local terminal_list_source="$REPO_ROOT/configs/ptyxis/ubuntu-xdg-terminals.list"
    local terminal_list_destination="$TARGET_HOME/.config/ubuntu-xdg-terminals.list"

    [[ -f "$source" ]] || {
        warn "Ptyxis palette source is absent: $source"
        return 0
    }

    backup_path "$destination"
    copy_file "$source" "$destination" 0644
    if [[ -f "$terminal_list_source" ]]; then
        backup_path "$terminal_list_destination"
        copy_file "$terminal_list_source" "$terminal_list_destination" 0644
    fi
    log "Installed the IB Glass Ptyxis palette."
}

make_user_helpers_executable() {
    local local_bin="$TARGET_HOME/.local/bin"

    [[ -d "$local_bin" ]] || return 0
    find "$local_bin" -maxdepth 1 -type f -exec chmod u+rx {} +
}

write_restore_report() {
    local report_dir="$STATE_DIR/reports"

    mkdir -p -- "$report_dir"
    REPORT_FILE="$report_dir/restored-config-$RUN_ID.tsv"
    printf 'asset\tpath\trequired\tstate\n' >"$REPORT_FILE"

    report_path bashrc "$TARGET_HOME/.bashrc" yes
    report_path local-bin "$TARGET_HOME/.local/bin" yes
    report_path fastfetch "$TARGET_HOME/.config/fastfetch" yes

    if [[ "$INSTALL_MODE" == "desktop" ]]; then
        report_path themes "$TARGET_HOME/.local/share/themes" yes
        report_path gtk3 "$TARGET_HOME/.config/gtk-3.0" yes
        report_path gtk4 "$TARGET_HOME/.config/gtk-4.0" yes
        report_path autostart "$TARGET_HOME/.config/autostart" yes
        report_path nautilus-python \
            "$TARGET_HOME/.local/share/nautilus-python/extensions" yes
        report_path ptyxis-palette \
            "$TARGET_HOME/.local/share/org.gnome.Ptyxis/palettes/IB-Glass.palette" \
            yes
        report_path default-terminal \
            "$TARGET_HOME/.config/ubuntu-xdg-terminals.list" \
            yes
        report_path account-face "$TARGET_HOME/.face" yes
    fi

    log "Configuration restore report: $REPORT_FILE"
}

main() {
    require_regular_user
    require_ubuntu
    assert_repo_path "home-dir"

    make_user_helpers_executable
    if [[ "$INSTALL_MODE" == "desktop" ]]; then
        ensure_legacy_theme_link
        install_ptyxis_palette
    fi
    write_restore_report

    log "Configuration reconciliation stage complete ($INSTALL_MODE mode)."
}

if [[ "${RICE_SOURCE_ONLY:-0}" != "1" ]]; then
    main "$@"
fi
