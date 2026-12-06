# UbuntuRicePack

Ibrahim Hussain's reproducible Ubuntu GNOME desktop configuration for Ubuntu
25.04 (GNOME 48) and Ubuntu 26.04 (GNOME 50). It restores the captured home
directory, packages, GNOME Dconf settings, extensions, terminal environment,
wallpapers, and VS Code configuration.

Ubuntu 25.04 is end of life. The installer can use Ubuntu's official archive
for Plucky, but Ubuntu 26.04 is the recommended profile.

## Desktop installation

Clone the repository on an already installed Ubuntu desktop, open a terminal
inside the logged-in GNOME session, and run it as the normal desktop user:

```bash
git clone https://github.com/ib-hussain/ubuntuRicePack.git
cd ubuntuRicePack
bash ./install-rice.sh --mode desktop
```

The first managed stage merges `home-dir/` into `~/` and overwrites matching
repository-managed files. It does not delete unrelated files already in the
home directory. Afterwards the installer installs packages, loads
`configs/dconf/dconf-complete.ini`, then applies the exact extension state in
`configs/extensions/installed.txt` and `configs/extensions/enabled.txt`.

Log out and back in once after completion so GNOME Shell loads newly copied
extension code.

## WSL installation

Run the installer from the normal WSL user account:

```bash
bash ./install-rice.sh --mode wsl
```

The WSL path restores the shared home configuration and development tools; it
does not run desktop GNOME stages. If the installer changes WSL systemd
settings, run `wsl --shutdown` in PowerShell before reopening Ubuntu.

## Extensions only

To copy only the repository-owned GNOME Shell extensions on Ubuntu or Arch:

```bash
bash scripts/install-rice-shell-extensions.sh
```

The full Ubuntu installer is preferred because it also installs Ubuntu's
system extension packages and applies the complete captured inventory.

## Optional local AI

Ollama and Open WebUI are independent of the base rice:

```bash
bash scripts/10-setup-local-ai-ollama-openwebui.sh
```

## Password repair

To set a short local password through the privileged system prompt:

```bash
bash scripts/09-set-local-password.sh
```

For an explicit backed-up PAM repair path:

```bash
bash scripts/09-set-local-password.sh --repair-pam
```
