#!/usr/bin/env bash
# Install the repository-owned GNOME extensions on Ubuntu or Arch. Desired
# enable/disable state comes from configs/extensions/{installed,enabled}.txt.

set -Eeuo pipefail
IFS=$'\n\t'
umask 022

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
SOURCE_ROOT="$REPO_ROOT/configs/extensions"
INSTALLED_INVENTORY="$SOURCE_ROOT/installed.txt"
ENABLED_INVENTORY="$SOURCE_ROOT/enabled.txt"
DEST_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/gnome-shell/extensions"
STATE_ROOT="${XDG_STATE_HOME:-$HOME/.local/state}/rice-shell-extensions"
RUN_ID="$(date +%Y%m%d-%H%M%S)-$$"
BACKUP_ROOT="$STATE_ROOT/backups/$RUN_ID"
REPORT_ROOT="$STATE_ROOT/reports"
LOG_FILE="$STATE_ROOT/install-$RUN_ID.log"
REQUESTED_GNOME_MAJOR="${RICE_GNOME_MAJOR:-}"
STATE_ONLY=0
INSTALL_ONLY=0
FAILURES=0

declare -a INSTALLED_UUIDS=()
declare -a ENABLED_UUIDS=()
declare -a DISABLED_UUIDS=()
declare -a CUSTOM_UUIDS=()

usage() {
    cat <<'USAGE'
Usage: install-rice-shell-extensions.sh [options]

Options:
  --state-only    Do not copy repository extension source; reapply states.
  --install-only  Copy and compile repository extensions without state changes.
  --help          Show this help.

This cross-distribution entry point installs every extension source directory
present in configs/extensions. It follows the captured inventory for extensions
that are available locally; the full Ubuntu installer also installs Ubuntu's
system extension packages.
USAGE
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --state-only)
            STATE_ONLY=1
            shift
            ;;
        --install-only)
            INSTALL_ONLY=1
            shift
            ;;
        --help | -h)
            usage
            exit 0
            ;;
        *)
            printf 'Unknown argument: %s\n' "$1" >&2
            exit 2
            ;;
    esac
done

mkdir -p -- "$STATE_ROOT" "$BACKUP_ROOT" "$REPORT_ROOT"

log() {
    printf '%s [INFO] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" |
        tee -a "$LOG_FILE"
}

warn() {
    printf '%s [WARN] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" |
        tee -a "$LOG_FILE" >&2
}

fail() {
    printf '%s [ERROR] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" |
        tee -a "$LOG_FILE" >&2
    exit 1
}

require_command() {
    command -v "$1" >/dev/null 2>&1 ||
        fail "Required command is missing: $1"
}

trim() {
    local value="$1"
    value="${value#"${value%%[![:space:]]*}"}"
    value="${value%"${value##*[![:space:]]}"}"
    printf '%s\n' "$value"
}

array_contains() {
    local needle="$1"
    shift
    local candidate=""

    for candidate in "$@"; do
        [[ "$candidate" == "$needle" ]] && return 0
    done
    return 1
}

read_uuid_inventory() {
    local source_file="$1"
    local destination_name="$2"
    local -n destination="$destination_name"
    local raw_line=""
    local uuid=""
    local -A seen=()

    [[ -f "$source_file" ]] || fail "Missing extension inventory: $source_file"
    destination=()
    while IFS= read -r raw_line || [[ -n "$raw_line" ]]; do
        raw_line="${raw_line%%#*}"
        uuid="$(trim "$raw_line")"
        [[ -n "$uuid" ]] || continue
        [[ "$uuid" =~ ^[^[:space:]@]+@[^[:space:]@]+$ ]] ||
            fail "Invalid extension UUID in $source_file: $uuid"
        [[ -z "${seen[$uuid]:-}" ]] ||
            fail "Duplicate extension UUID in $source_file: $uuid"
        seen["$uuid"]=1
        destination+=("$uuid")
    done <"$source_file"
    ((${#destination[@]} > 0)) || fail "Extension inventory is empty: $source_file"
}

detect_gnome_major() {
    local output=""
    output="$(gnome-shell --version 2>/dev/null)" ||
        fail "Could not read the GNOME Shell version."
    if [[ "$output" =~ ([0-9]+)(\.[0-9]+)+ ]]; then
        printf '%s\n' "${BASH_REMATCH[1]}"
    else
        fail "Could not parse GNOME Shell version: $output"
    fi
}

discover_custom_extensions() {
    local metadata_file=""
    local uuid=""
    local -a metadata_files=()

    mapfile -d '' -t metadata_files < <(
        find "$SOURCE_ROOT" \
            -mindepth 2 \
            -maxdepth 2 \
            -type f \
            -name metadata.json \
            -print0 | sort -z
    )
    for metadata_file in "${metadata_files[@]}"; do
        uuid="$(basename -- "$(dirname -- "$metadata_file")")"
        array_contains "$uuid" "${INSTALLED_UUIDS[@]}" ||
            fail "Repository extension is absent from installed.txt: $uuid"
        CUSTOM_UUIDS+=("$uuid")
    done
    ((${#CUSTOM_UUIDS[@]} > 0)) ||
        fail "No repository extension source directories were found."
}

validate_source() {
    local uuid="$1"
    local shell_major="$2"

    python3 - "$SOURCE_ROOT/$uuid/metadata.json" "$uuid" "$shell_major" <<'PY'
import json
from pathlib import Path
import sys

path = Path(sys.argv[1])
uuid = sys.argv[2]
major = sys.argv[3]
metadata = json.loads(path.read_text(encoding="utf-8"))
if metadata.get("uuid") != uuid:
    raise SystemExit(f"{path}: UUID mismatch")
if major not in {str(value) for value in metadata.get("shell-version", [])}:
    raise SystemExit(f"{uuid}: GNOME Shell {major} is not declared")
PY
}

install_extension() {
    local uuid="$1"
    local shell_major="$2"
    local source="$SOURCE_ROOT/$uuid"
    local destination="$DEST_ROOT/$uuid"

    validate_source "$uuid" "$shell_major" ||
        fail "Extension source validation failed: $uuid"
    if [[ -e "$destination" || -L "$destination" ]]; then
        cp -a -- "$destination" "$BACKUP_ROOT/$uuid"
        log "Backed up $uuid."
    fi
    mkdir -p -- "$destination"
    rsync -a --delete -- "$source/" "$destination/"
    if [[ -d "$destination/schemas" ]]; then
        rm -f -- "$destination/schemas/gschemas.compiled"
        glib-compile-schemas --strict "$destination/schemas" ||
            fail "Schema compilation failed: $uuid"
    fi
    log "Installed repository extension: $uuid"
}

extension_present() {
    local uuid="$1"
    local installed=""

    [[ -f "$DEST_ROOT/$uuid/metadata.json" ]] && return 0
    [[ -f "/usr/share/gnome-shell/extensions/$uuid/metadata.json" ]] && return 0
    installed="$(gnome-extensions list 2>/dev/null || true)"
    grep -Fqx -- "$uuid" <<<"$installed"
}

persist_state() {
    local uuid="$1"
    local desired="$2"

    python3 - "$uuid" "$desired" <<'PY'
import ast
import subprocess
import sys

uuid, desired = sys.argv[1:]
schema = "org.gnome.shell"

def read(key):
    value = subprocess.run(
        ["gsettings", "get", schema, key], check=True, text=True,
        stdout=subprocess.PIPE,
    ).stdout.strip()
    if value.startswith("@as "):
        value = value[4:]
    parsed = ast.literal_eval(value)
    return list(parsed) if isinstance(parsed, list) else []

def write(key, values):
    rendered = "[" + ", ".join(repr(value) for value in values) + "]"
    subprocess.run(["gsettings", "set", schema, key, rendered], check=True)

enabled = read("enabled-extensions")
disabled = read("disabled-extensions")
if desired == "enable":
    if uuid not in enabled:
        enabled.append(uuid)
    disabled = [value for value in disabled if value != uuid]
else:
    enabled = [value for value in enabled if value != uuid]
    if uuid not in disabled:
        disabled.append(uuid)
write("enabled-extensions", enabled)
write("disabled-extensions", disabled)
PY
}

apply_available_states() {
    local uuid=""
    local desired=""

    for uuid in "${INSTALLED_UUIDS[@]}"; do
        desired="disable"
        array_contains "$uuid" "${ENABLED_UUIDS[@]}" && desired="enable"
        if ! extension_present "$uuid"; then
            if [[ "$desired" == "enable" ]]; then
                warn "Enabled-inventory extension is unavailable here: $uuid"
            fi
            continue
        fi
        if ! gnome-extensions "$desired" "$uuid" >/dev/null 2>&1; then
            persist_state "$uuid" "$desired" || {
                warn "Could not persist $desired for $uuid"
                FAILURES=$((FAILURES + 1))
            }
        fi
    done
}

write_report() {
    local report="$REPORT_ROOT/extensions-$RUN_ID.tsv"
    local uuid=""
    local desired=""
    local present="no"

    printf 'uuid\tdesired\tpresent\n' >"$report"
    for uuid in "${INSTALLED_UUIDS[@]}"; do
        desired="disabled"
        array_contains "$uuid" "${ENABLED_UUIDS[@]}" && desired="enabled"
        extension_present "$uuid" && present="yes" || present="no"
        printf '%s\t%s\t%s\n' "$uuid" "$desired" "$present" >>"$report"
    done
    log "Extension report: $report"
}

main() {
    local shell_major=""
    local uuid=""

    [[ "$EUID" -ne 0 ]] ||
        fail "Run this as the logged-in GNOME user, not with sudo."
    [[ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]] ||
        fail "No user D-Bus session was detected. Run this inside GNOME."

    require_command gnome-shell
    require_command gnome-extensions
    require_command gsettings
    require_command glib-compile-schemas
    require_command python3
    require_command rsync

    read_uuid_inventory "$INSTALLED_INVENTORY" INSTALLED_UUIDS
    read_uuid_inventory "$ENABLED_INVENTORY" ENABLED_UUIDS
    discover_custom_extensions
    shell_major="$(detect_gnome_major)"
    if [[ -n "$REQUESTED_GNOME_MAJOR" &&
        "$shell_major" != "$REQUESTED_GNOME_MAJOR" ]]
    then
        fail "RICE_GNOME_MAJOR requests GNOME $REQUESTED_GNOME_MAJOR; found $shell_major."
    fi

    if [[ "$STATE_ONLY" == "0" ]]; then
        mkdir -p -- "$DEST_ROOT"
        for uuid in "${CUSTOM_UUIDS[@]}"; do
            install_extension "$uuid" "$shell_major"
        done
    else
        log "State-only mode: source copying was skipped."
    fi

    if [[ "$INSTALL_ONLY" == "0" ]]; then
        apply_available_states
    else
        log "Install-only mode: extension states were left unchanged."
    fi

    write_report
    ((FAILURES == 0)) || fail "Extension setup completed with $FAILURES error(s)."
    log "Repository extensions are installed. Log out and back in to load fresh code."
}

main "$@"
