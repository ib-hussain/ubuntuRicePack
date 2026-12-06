#!/usr/bin/env bash
# Create Windows-style desktop launchers and produce a final installation audit.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=00-common.sh
source "$SCRIPT_DIR/00-common.sh"

STRICT_FINAL_VERIFY="${STRICT_FINAL_VERIFY:-1}"
FINAL_FAILURES=0
FINAL_WARNINGS=0
REPORT_FILE=""
readonly EXTENSION_SOURCE="$REPO_ROOT/configs/extensions"
readonly INSTALLED_EXTENSION_INVENTORY="$EXTENSION_SOURCE/installed.txt"
readonly ENABLED_EXTENSION_INVENTORY="$EXTENSION_SOURCE/enabled.txt"
declare -a REQUIRED_ENABLED_EXTENSIONS=()
declare -a REQUIRED_DISABLED_EXTENSIONS=()
declare -a REPOSITORY_EXTENSION_UUIDS=()

DESKTOP_DIR=""
APPLICATION_DIR="$TARGET_HOME/.local/share/applications"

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

read_extension_inventory() {
    local source_file="$1"
    local destination_name="$2"
    local -n destination="$destination_name"
    local raw_line=""
    local uuid=""
    local -A seen=()

    [[ -f "$source_file" ]] || fail "Extension inventory is missing: $source_file"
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

    ((${#destination[@]} > 0)) ||
        fail "Extension inventory is empty: $source_file"
}

load_extension_inventory() {
    local uuid=""
    local metadata_file=""
    local -a installed=()

    read_extension_inventory "$INSTALLED_EXTENSION_INVENTORY" installed
    read_extension_inventory "$ENABLED_EXTENSION_INVENTORY" REQUIRED_ENABLED_EXTENSIONS
    REQUIRED_DISABLED_EXTENSIONS=()
    for uuid in "${REQUIRED_ENABLED_EXTENSIONS[@]}"; do
        array_contains "$uuid" "${installed[@]}" ||
            fail "enabled.txt contains an extension absent from installed.txt: $uuid"
    done
    for uuid in "${installed[@]}"; do
        if ! array_contains "$uuid" "${REQUIRED_ENABLED_EXTENSIONS[@]}"; then
            REQUIRED_DISABLED_EXTENSIONS+=("$uuid")
        fi
    done

    REPOSITORY_EXTENSION_UUIDS=()
    while IFS= read -r -d '' metadata_file; do
        uuid="$(basename -- "$(dirname -- "$metadata_file")")"
        array_contains "$uuid" "${installed[@]}" ||
            fail "Repository extension is absent from installed.txt: $uuid"
        REPOSITORY_EXTENSION_UUIDS+=("$uuid")
    done < <(
        find "$EXTENSION_SOURCE" \
            -mindepth 2 \
            -maxdepth 2 \
            -type f \
            -name metadata.json \
            -print0 | sort -z
    )

    ((${#REPOSITORY_EXTENSION_UUIDS[@]} > 0)) ||
        fail "No repository extension source directories were found in $EXTENSION_SOURCE"
}

report_line() {
    local category="$1"
    local subject="$2"
    local expected="$3"
    local actual="$4"
    local result="$5"

    printf '%s\t%s\t%s\t%s\t%s\n' \
        "$category" "$subject" "$expected" "$actual" "$result" \
        >>"$REPORT_FILE"
}

record_failure() {
    local category="$1"
    local subject="$2"
    local expected="$3"
    local actual="$4"

    report_line "$category" "$subject" "$expected" "$actual" FAIL
    warn "$category check failed: $subject (expected $expected; got $actual)"
    FINAL_FAILURES=$((FINAL_FAILURES + 1))
}

record_warning() {
    local category="$1"
    local subject="$2"
    local expected="$3"
    local actual="$4"

    report_line "$category" "$subject" "$expected" "$actual" WARN
    warn "$category check warning: $subject (expected $expected; got $actual)"
    FINAL_WARNINGS=$((FINAL_WARNINGS + 1))
}

trust_launcher() {
    local launcher="$1"

    chmod 0755 "$launcher"
    gio set "$launcher" metadata::trusted true >/dev/null 2>&1 || true
}

create_desktop_launcher() {
    local display_name="$1"
    shift

    local source_file=""
    local destination_file=""

    source_file="$(find_desktop_file "$@" || true)"
    if [[ -z "$source_file" ]]; then
        warn "No installed application launcher was found for: $display_name"
        return 0
    fi

    destination_file="$DESKTOP_DIR/$(basename -- "$source_file")"
    backup_path "$destination_file"
    cp -a -- "$source_file" "$destination_file"
    trust_launcher "$destination_file"
    log "Created desktop launcher: $display_name -> $destination_file"
}

create_desktop_launchers() {
    log "Creating the requested Windows-style desktop launchers."

    create_desktop_launcher \
        "Google Chrome" \
        google-chrome.desktop \
        google-chrome-stable.desktop
    create_desktop_launcher \
        "Visual Studio Code" \
        code.desktop \
        visual-studio-code.desktop
    create_desktop_launcher \
        "Files" \
        org.gnome.Nautilus.desktop \
        nautilus.desktop
    create_desktop_launcher \
        "Terminal" \
        org.gnome.Ptyxis.desktop \
        org.gnome.Terminal.desktop \
        gnome-terminal.desktop
    create_desktop_launcher \
        "Audacious" \
        audacious.desktop
}

configure_ding() {
    local schema="org.gnome.shell.extensions.ding"

    if ! schema_exists "$schema"; then
        warn "DING is unavailable; launchers exist but may not appear on the desktop."
        return 0
    fi

    gs_set "$schema" show-trash "true"
    gs_set "$schema" show-home "false"
    gs_set "$schema" show-volumes "false"
    gs_set "$schema" show-network-volumes "false"
    gs_set "$schema" show-link-emblem "true"

    if gnome-extensions list 2>/dev/null |
        grep -Fqx "ding@rastersoft.com"
    then
        gnome-extensions enable "ding@rastersoft.com" >/dev/null 2>&1 || true
    fi
}

remove_managed_gdm_branding() {
    local removed=0
    local managed_file=""

    # The requested GDM-logo value is effectively zero: no logo/background
    # override is installed. Remove only files managed by earlier rice builds.
    for managed_file in \
        /etc/dconf/db/gdm.d/90-rice-login-background \
        /etc/dconf/db/gdm.d/90-ubuntuRicePack-logo \
        /etc/dconf/db/gdm.d/90-ubuntu-rice-pack-logo
    do
        if run_root test -e "$managed_file"; then
            run_root rm -f -- "$managed_file"
            removed=1
        fi
    done

    if run_root test -e /usr/local/share/ubuntuRicePack/ib.png; then
        run_root rm -f -- /usr/local/share/ubuntuRicePack/ib.png
        removed=1
    fi

    if ((removed == 1)); then
        run_root dconf update
        log "Removed GDM branding left by an earlier UbuntuRicePack revision."
    else
        log "No UbuntuRicePack GDM logo or background override is installed."
    fi
}

configure_git() {
    git config --global user.name "Ibrahim Hussain"
    git config --global user.email "ibrahimbeaconarion@gmail.com"
    git config --global init.defaultBranch main
    git config --global core.editor nano
    git config --global push.default simple
}

enable_power_profiles_daemon() {
    if ! have_systemd; then
        warn "systemd is not PID 1; power-profiles-daemon enablement was skipped."
        return 0
    fi

    if systemctl list-unit-files power-profiles-daemon.service \
        >/dev/null 2>&1
    then
        run_root systemctl enable --now power-profiles-daemon.service ||
            warn "Could not enable power-profiles-daemon."
    fi
}

verify_command() {
    local command_name="$1"
    local command_path=""

    if command_path="$(command -v "$command_name" 2>/dev/null)"; then
        report_line command "$command_name" available "$command_path" PASS
    else
        record_failure command "$command_name" available "not found"
    fi
}

verify_any_command() {
    local subject="$1"
    shift
    local command_name=""
    local command_path=""

    for command_name in "$@"; do
        if command_path="$(command -v "$command_name" 2>/dev/null)"; then
            report_line command "$subject" available "$command_path" PASS
            return 0
        fi
    done

    record_failure command "$subject" available "none of: $*"
}

verify_package() {
    local package_name="$1"
    local status=""

    status="$(
        dpkg-query -W -f='${db:Status-Status}' "$package_name" 2>/dev/null ||
            true
    )"
    if [[ "$status" == "installed" ]]; then
        report_line package "$package_name" installed installed PASS
    else
        record_failure package "$package_name" installed "${status:-not installed}"
    fi
}

verify_release_specific_packages() {
    case "$RICE_UBUNTU_VERSION" in
        25.04)
            # Plucky ships VLC 3.0.21, whose Ubuntu binary set has no separate
            # PipeWire plugin package. The remaining requested VLC plugins are
            # still verified individually below.
            report_line \
                package \
                vlc-plugin-pipewire \
                "not packaged on Ubuntu 25.04" \
                "not applicable" \
                SKIP
            ;;
        26.04)
            verify_package vlc-plugin-pipewire
            ;;
        *)
            record_failure \
                package \
                vlc-plugin-pipewire \
                "known release policy" \
                "$RICE_UBUNTU_VERSION"
            ;;
    esac
}

verify_desktop_launcher() {
    local display_name="$1"
    shift
    local desktop_id=""

    for desktop_id in "$@"; do
        if [[ -x "$DESKTOP_DIR/$desktop_id" ]]; then
            report_line \
                desktop-launcher \
                "$display_name" \
                executable \
                "$DESKTOP_DIR/$desktop_id" \
                PASS
            return 0
        fi
    done

    record_failure \
        desktop-launcher \
        "$display_name" \
        executable \
        "not found in $DESKTOP_DIR"
}

verify_regular_file() {
    local category="$1"
    local subject="$2"
    local path="$3"

    if [[ -f "$path" ]]; then
        report_line "$category" "$subject" present "$path" PASS
    else
        record_failure "$category" "$subject" present "missing: $path"
    fi
}

verify_nautilus_python() {
    local extension_file="$TARGET_HOME/.local/share/nautilus-python/extensions/ib_context_tools.py"

    verify_package python3-nautilus
    verify_regular_file \
        nautilus-python \
        ib_context_tools.py \
        "$extension_file"

    if [[ -f "$extension_file" ]]; then
        if python3 - "$extension_file" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
compile(path.read_text(encoding="utf-8"), str(path), "exec")
PY
        then
            report_line nautilus-python syntax valid valid PASS
        else
            record_failure nautilus-python syntax valid invalid
        fi
    fi
}

verify_vscode_health() {
    local extension_inventory=""
    local migration_marker="$STATE_DIR/migrations/vscode-profile-v2.complete"
    local state_file=""
    local poisoned_state=0

    verify_regular_file \
        vscode \
        profile-migration \
        "$migration_marker"

    if extension_inventory="$(code --list-extensions 2>>"$LOG_FILE")"; then
        report_line \
            vscode \
            extension-database \
            readable \
            "${extension_inventory//$'\n'/,}" \
            PASS
    else
        record_failure \
            vscode \
            extension-database \
            readable \
            "code --list-extensions failed"
    fi

    for state_file in \
        "$TARGET_HOME/.vscode/extensions/extensions.json" \
        "$TARGET_HOME/.vscode/extensions/extensions-list.json"
    do
        [[ -f "$state_file" ]] || continue

        if python3 - "$state_file" <<'PY'
import json
from pathlib import Path
import sys

path = Path(sys.argv[1])
try:
    data = json.loads(path.read_text(encoding="utf-8"))
except (OSError, UnicodeDecodeError, json.JSONDecodeError):
    raise SystemExit(0)

if isinstance(data, dict) and "recommendations" in data:
    raise SystemExit(0)

if path.name == "extensions-list.json" and isinstance(data, list):
    for item in data:
        location = item.get("location", {}) if isinstance(item, dict) else {}
        captured_path = str(location.get("path", "")).lower()
        if captured_path.startswith("/c:/") or captured_path.startswith("c:/"):
            raise SystemExit(0)

raise SystemExit(1)
PY
        then
            poisoned_state=1
            record_failure \
                vscode \
                "$(basename -- "$state_file")" \
                "valid local runtime metadata" \
                "invalid or captured cross-platform state"
        fi
    done

    if ((poisoned_state == 0)); then
        report_line \
            vscode \
            extension-state-format \
            healthy \
            healthy \
            PASS
    fi
}

verify_ptyxis_configuration() {
    local terminal_list="$TARGET_HOME/.config/ubuntu-xdg-terminals.list"
    local palette_file="$TARGET_HOME/.local/share/org.gnome.Ptyxis/palettes/IB-Glass.palette"
    local first_terminal=""
    local profile_uuid=""

    verify_package ptyxis
    verify_package xdg-terminal-exec
    verify_regular_file ptyxis "IB Glass palette" "$palette_file"
    verify_regular_file ptyxis "Ubuntu terminal preference" "$terminal_list"

    [[ -f "$terminal_list" ]] &&
        first_terminal="$(sed -n '1p' "$terminal_list")"
    if [[ "$first_terminal" == "org.gnome.Ptyxis.desktop:new-window" ]]; then
        report_line \
            ptyxis \
            default-terminal \
            org.gnome.Ptyxis.desktop:new-window \
            "$first_terminal" \
            PASS
    else
        record_failure \
            ptyxis \
            default-terminal \
            org.gnome.Ptyxis.desktop:new-window \
            "${first_terminal:-unset}"
    fi

    verify_gsettings org.gnome.Ptyxis use-system-font false
    verify_gsettings org.gnome.Ptyxis font-name "'Noto Sans Mono 12'"
    verify_gsettings org.gnome.Ptyxis interface-style "'dark'"
    profile_uuid="$(
        gsettings get org.gnome.Ptyxis default-profile-uuid 2>/dev/null |
            tr -d "'" || true
    )"
    if [[ -n "$profile_uuid" ]]; then
        verify_relocatable_gsettings \
            org.gnome.Ptyxis.Profile \
            "/org/gnome/Ptyxis/Profiles/$profile_uuid/" \
            palette \
            "'IB-Glass'"
    else
        record_failure ptyxis default-profile-uuid set unset
    fi
}

extension_present() {
    local uuid="$1"

    [[ -f "$TARGET_HOME/.local/share/gnome-shell/extensions/$uuid/metadata.json" ]] ||
        [[ -f "/usr/share/gnome-shell/extensions/$uuid/metadata.json" ]] ||
        gnome-extensions list 2>/dev/null |
            grep -Fx "$uuid" >/dev/null
}

extension_enabled() {
    local uuid="$1"

    gnome-extensions list --enabled 2>/dev/null |
        grep -Fx "$uuid" >/dev/null ||
        gsettings get org.gnome.shell enabled-extensions 2>/dev/null |
            grep -Fq "'$uuid'"
}

enabled_extension_is_release_optional() {
    local uuid="$1"

    # The captured inventory is from Ubuntu 26.04 / GNOME 50. Ubuntu 25.04
    # does not ship the newer Web Search Provider, so its absence is reported
    # as a compatibility warning instead of invalidating that supported path.
    case "${RICE_UBUNTU_VERSION:-}:$uuid" in
        25.04:web-search-provider@ubuntu.com)
            return 0
            ;;
    esac
    return 1
}

verify_extension() {
    local uuid="$1"
    local desired="$2"
    local actual="not-installed"

    if extension_present "$uuid"; then
        if extension_enabled "$uuid"; then
            actual="enabled"
        else
            actual="disabled"
        fi
    fi

    if [[ "$actual" == "$desired" ||
        ("$desired" == "disabled" && "$actual" == "not-installed") ]]
    then
        report_line extension "$uuid" "$desired" "$actual" PASS
    elif [[ "$desired" == "enabled" && "$actual" == "not-installed" ]] &&
        enabled_extension_is_release_optional "$uuid"
    then
        record_warning extension "$uuid" "$desired" "unavailable on Ubuntu $RICE_UBUNTU_VERSION"
    else
        record_failure extension "$uuid" "$desired" "$actual"
    fi
}

verify_extension_runtime() {
    local uuid="$1"
    local state=""
    local error=""

    state="$(
        gnome-extensions info "$uuid" 2>/dev/null |
            sed -n 's/^[[:space:]]*State:[[:space:]]*//p' |
            head -n 1 || true
    )"
    error="$(
        gnome-extensions info "$uuid" 2>/dev/null |
            sed -n 's/^[[:space:]]*Error:[[:space:]]*//p' |
            head -n 1 || true
    )"

    case "$state" in
        ACTIVE)
            report_line extension-runtime "$uuid" ACTIVE ACTIVE PASS
            ;;
        ERROR)
            record_failure \
                extension-runtime \
                "$uuid" \
                ACTIVE \
                "ERROR: ${error:-unknown error}"
            ;;
        "")
            # A user extension copied into the current session becomes visible
            # to GNOME Shell only after logout/login.
            record_warning \
                extension-runtime \
                "$uuid" \
                "ACTIVE after login" \
                "not loaded by current Shell process"
            ;;
        *)
            record_warning \
                extension-runtime \
                "$uuid" \
                "ACTIVE after login" \
                "$state"
            ;;
    esac
}

verify_repository_extension_assets() {
    local uuid=""
    local destination=""

    for uuid in "${REPOSITORY_EXTENSION_UUIDS[@]}"; do
        destination="$TARGET_HOME/.local/share/gnome-shell/extensions/$uuid"
        if [[ -f "$destination/metadata.json" ]]; then
            report_line \
                extension-asset \
                "$uuid metadata" \
                present \
                present \
                PASS
        else
            record_failure \
                extension-asset \
                "$uuid metadata" \
                present \
                missing
        fi
    done
}

verify_gsettings() {
    local schema="$1"
    local key="$2"
    local expected="$3"
    local actual=""

    if ! schema_key_exists "$schema" "$key"; then
        record_warning \
            gsettings \
            "$schema $key" \
            "$expected" \
            "schema/key unavailable"
        return 0
    fi

    actual="$(gsettings get "$schema" "$key" 2>/dev/null || true)"
    if [[ "$actual" == "$expected" ]]; then
        report_line gsettings "$schema $key" "$expected" "$actual" PASS
    else
        record_failure gsettings "$schema $key" "$expected" "$actual"
    fi
}

verify_relocatable_gsettings() {
    local schema="$1"
    local path="$2"
    local key="$3"
    local expected="$4"
    local target="$schema:$path"
    local actual=""

    actual="$(gsettings get "$target" "$key" 2>/dev/null || true)"
    if [[ "$actual" == "$expected" ]]; then
        report_line gsettings "$target $key" "$expected" "$actual" PASS
    else
        record_failure \
            gsettings \
            "$target $key" \
            "$expected" \
            "${actual:-schema/key unavailable}"
    fi
}

verify_nerd_fonts() {
    local family=""
    local match=""

    if ! command -v fc-list >/dev/null 2>&1; then
        record_failure fontconfig fc-list available "not found"
        return 0
    fi

    for family in \
        "JetBrainsMono Nerd Font" \
        "NotoSansM Nerd Font" \
        "Symbols Nerd Font"
    do
        if match="$(font_family_match "$family")"; then
            report_line font "$family" installed "$match" PASS
        else
            record_failure font "$family" installed "not matched"
        fi
    done
}

verify_wallpapers() {
    local wallpaper_dir="$TARGET_HOME/.local/share/backgrounds/rice/wallpapers"
    local count=0

    if [[ -d "$wallpaper_dir" ]]; then
        count="$(
            find "$wallpaper_dir" -type f \
                \( -iname '*.png' -o -iname '*.jpg' -o \
                    -iname '*.jpeg' -o -iname '*.webp' \) |
                wc -l
        )"
    fi

    if ((count > 0)); then
        report_line wallpaper downloaded-files ">0" "$count" PASS
    else
        record_failure wallpaper downloaded-files ">0" "$count"
    fi

    if systemctl --user is-enabled rice-wallpaper-rotator.service \
        >/dev/null 2>&1
    then
        report_line \
            service \
            rice-wallpaper-rotator.service \
            enabled \
            enabled \
            PASS
    else
        record_failure \
            service \
            rice-wallpaper-rotator.service \
            enabled \
            "not enabled"
    fi
}

verify_no_gdm_branding() {
    local managed_file=""

    for managed_file in \
        /etc/dconf/db/gdm.d/90-rice-login-background \
        /etc/dconf/db/gdm.d/90-ubuntuRicePack-logo \
        /etc/dconf/db/gdm.d/90-ubuntu-rice-pack-logo \
        /usr/local/share/ubuntuRicePack/ib.png
    do
        if run_root test -e "$managed_file"; then
            record_failure gdm "$managed_file" absent present
        else
            report_line gdm "$managed_file" absent absent PASS
        fi
    done
}

write_final_report() {
    local uuid=""
    local report_dir="$STATE_DIR/reports"

    mkdir -p -- "$report_dir"
    REPORT_FILE="$report_dir/final-desktop-$RUN_ID.tsv"
    printf 'category\tsubject\texpected\tactual\tresult\n' >"$REPORT_FILE"

    log "Running the comprehensive UbuntuRicePack desktop verification."

    for uuid in \
        git curl gsettings gnome-extensions fastfetch eza rg fzf zoxide \
        google-chrome-stable code nautilus audacious unrar \
        gnome-browser-connector gnome-screenshot sxhkd vlc
    do
        verify_command "$uuid"
    done
    verify_any_command terminal gnome-terminal ptyxis kgx gnome-console
    verify_any_command ImageMagick magick convert

    for uuid in \
        imagemagick \
        papirus-icon-theme \
        audacious \
        audacious-plugins \
        unrar \
        gnome-browser-connector \
        gnome-screenshot \
        sxhkd \
        vlc \
        vlc-plugin-access-extra \
        vlc-plugin-base \
        vlc-plugin-fluidsynth \
        vlc-plugin-jack \
        vlc-plugin-notify \
        vlc-plugin-qt \
        vlc-plugin-samba \
        vlc-plugin-skins2 \
        vlc-plugin-svg \
        vlc-plugin-video-output \
        vlc-plugin-video-splitter \
        vlc-plugin-visualization \
        vlc-l10n
    do
        verify_package "$uuid"
    done
    verify_release_specific_packages

    verify_desktop_launcher \
        "Google Chrome" \
        google-chrome.desktop \
        google-chrome-stable.desktop
    verify_desktop_launcher \
        "Visual Studio Code" \
        code.desktop \
        visual-studio-code.desktop
    verify_desktop_launcher \
        "Files" \
        org.gnome.Nautilus.desktop \
        nautilus.desktop
    verify_desktop_launcher \
        "Terminal" \
        org.gnome.Ptyxis.desktop \
        org.gnome.Terminal.desktop \
        gnome-terminal.desktop
    verify_desktop_launcher "Audacious" audacious.desktop
    verify_nautilus_python
    verify_vscode_health
    verify_ptyxis_configuration

    for uuid in "${REQUIRED_ENABLED_EXTENSIONS[@]}"; do
        verify_extension "$uuid" enabled
    done
    for uuid in "${REQUIRED_DISABLED_EXTENSIONS[@]}"; do
        verify_extension "$uuid" disabled
    done
    for uuid in "${REPOSITORY_EXTENSION_UUIDS[@]}"; do
        if array_contains "$uuid" "${REQUIRED_ENABLED_EXTENSIONS[@]}"; then
            verify_extension_runtime "$uuid"
        fi
    done
    verify_repository_extension_assets

    verify_gsettings \
        org.gnome.desktop.interface gtk-theme "'MacTahoe-Dark-blue'"
    verify_gsettings \
        org.gnome.desktop.interface icon-theme "'Papirus-Dark'"
    verify_gsettings \
        org.gnome.desktop.interface color-scheme "'prefer-dark'"
    verify_gsettings \
        org.gnome.shell.extensions.user-theme name "'MacTahoe-Dark-blue'"
    verify_relocatable_gsettings \
        org.gnome.settings-daemon.plugins.media-keys.custom-keybinding \
        /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/files/ \
        binding \
        "'<Super>e'"
    verify_relocatable_gsettings \
        org.gnome.settings-daemon.plugins.media-keys.custom-keybinding \
        /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/files/ \
        command \
        "'nautilus'"
    verify_relocatable_gsettings \
        org.gnome.settings-daemon.plugins.media-keys.custom-keybinding \
        /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/settings/ \
        binding \
        "'<Super>i'"
    verify_relocatable_gsettings \
        org.gnome.settings-daemon.plugins.media-keys.custom-keybinding \
        /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/settings/ \
        command \
        "'gnome-control-center'"

    if schema_key_exists org.gnome.shell.extensions.ding show-trash; then
        verify_gsettings \
            org.gnome.shell.extensions.ding show-trash "true"
    fi

    verify_nerd_fonts
    verify_wallpapers
    verify_no_gdm_branding

    if command -v snap >/dev/null 2>&1 ||
        apt_package_installed snapd
    then
        record_failure no-snap snapd absent present
    else
        report_line no-snap snapd absent absent PASS
    fi

    log "Final desktop verification report: $REPORT_FILE"
}

main() {
    require_gnome_session
    require_ubuntu
    assert_repo_path "configs/extensions/installed.txt"
    assert_repo_path "configs/extensions/enabled.txt"
    load_extension_inventory

    DESKTOP_DIR="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
    DESKTOP_DIR="${DESKTOP_DIR:-$TARGET_HOME/Desktop}"
    mkdir -p -- "$DESKTOP_DIR" "$APPLICATION_DIR"

    create_desktop_launchers
    configure_ding
    remove_managed_gdm_branding
    configure_git
    enable_power_profiles_daemon

    update-desktop-database "$APPLICATION_DIR" >/dev/null 2>&1 || true
    nautilus -q >/dev/null 2>&1 || true
    write_final_report

    if ((FINAL_FAILURES > 0)); then
        if [[ "$STRICT_FINAL_VERIFY" == "1" ]]; then
            fail "Final verification found $FINAL_FAILURES failure(s)."
        fi
        warn "Final verification found $FINAL_FAILURES failure(s) and $FINAL_WARNINGS warning(s)."
        warn "Review $REPORT_FILE. A freshly installed Shell extension may need one logout/login."
    else
        log "Final verification passed with $FINAL_WARNINGS warning(s)."
    fi

    log "Desktop finalization is complete. Log out and back in once."
}

if [[ "${RICE_SOURCE_ONLY:-0}" != "1" ]]; then
    main "$@"
fi
