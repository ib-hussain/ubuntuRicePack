cd /DataDrive/Downloads/Repositories/ubuntuRicePack/archive-settings

# 1) all-gsettings.txt – group all gsettings keys by schema
{
    echo "=== Full gsettings export ==="
    gsettings list-recursively | awk '
        {
            schema = $1
            key = $2
            type = $3
            value = substr($0, index($0,$4))
            if (schema != prev_schema) {
                if (NR > 1) print ""
                print "[" schema "]"
                prev_schema = schema
            }
            print schema " " key " " type " " value
        }
    '
} > all-gsettings.txt

# 2) dconf-full.conf – full dconf dump
dconf dump / > dconf-full.conf

# 3) extensions-list.txt – list installed extensions
gnome-extensions list | sort > extensions-list.txt

# 4) extensions-settings.dconf – dconf dump of extensions settings
# (This gives full paths; you can later strip prefix if needed)
dconf dump /org/gnome/shell/extensions/ > extensions-settings.dconf

# 5) keybindings.txt – custom and WM keybindings
{
    echo "=== WM Keybindings ==="
    gsettings list-recursively org.gnome.desktop.wm.keybindings
    echo ""
    echo "=== Media Keys ==="
    gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys
    echo ""
    echo "=== Shell Keybindings ==="
    gsettings list-recursively org.gnome.shell.keybindings
    echo ""
    echo "=== Custom Keybindings ==="
    gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys.custom-keybinding
} > keybindings.txt

# 6) terminal-settings.dconf – terminal profiles dump
dconf dump /org/gnome/terminal/legacy/ > terminal-settings.dconf

# 7) summary.txt – concise overview
{
    echo "Export date: $(date)"
    echo "Hostname: $(hostname)"
    echo ""
    echo "--- Appearance ---"
    echo "GTK theme: '$(gsettings get org.gnome.desktop.interface gtk-theme)'"
    echo "Icon theme: '$(gsettings get org.gnome.desktop.interface icon-theme)'"
    echo "Cursor theme: '$(gsettings get org.gnome.desktop.interface cursor-theme)'"
    echo "Font: '$(gsettings get org.gnome.desktop.interface font-name)'"
    echo "Monospace font: '$(gsettings get org.gnome.desktop.interface monospace-font-name)'"
    echo "Wallpaper URI: '$(gsettings get org.gnome.desktop.background picture-uri)'"
    echo "Dark mode: '$(gsettings get org.gnome.desktop.interface color-scheme)'"
    echo ""
    echo "--- Power ---"
    echo "Sleep timeout AC: $(gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-ac-timeout)"
    echo "Sleep timeout battery: $(gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-battery-timeout)"
    echo ""
    echo "--- Extensions (enabled) ---"
    gnome-extensions list --enabled | sort
    echo ""
    echo "--- Extensions (disabled) ---"
    gnome-extensions list --disabled | sort
} > summary.txt
{
    echo "=== Power Profile System ==="
    echo "CPU Governor: $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)"
    echo "Energy Performance Preference: $(cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference 2>/dev/null || echo N/A)"
    echo "Swappiness: $(cat /proc/sys/vm/swappiness)"
    echo "Idle States Disabled: $(cat /sys/devices/system/cpu/cpu0/cpuidle/state*/disable 2>/dev/null | tr '\n' ' ')"
    echo ""
    echo "=== Last Power Mode Change ==="
    tail -5 ~/.local/state/ubuntuRicePack/logs/power-profiles.log
} > power-profiles.txt
