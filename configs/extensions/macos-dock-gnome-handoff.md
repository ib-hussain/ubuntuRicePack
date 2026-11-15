# MacOS Dock for GNOME 50: handoff notes

**Status (14 Nov 2026).** The extension is rewritten from `macos-dock.html` as a GNOME Shell 50 extension. It is checked against the page in Chromium and against strict stand-ins for the shell. It has **not been run in a real GNOME Shell 50**, because no such session was available. Ubuntu comes first, Arch next.

## Files sent in the chat (not stored here)

- `MacOSDock-rewrite.zip`: the whole repo, without `node_modules`, `dist` and `assets/`.
- `macos-dock@vinnytherobot.github.io.v1.2.11-b.zip`: the installable extension (`gnome-extensions install --force <zip>`).

## Install on Ubuntu 26.04 (GNOME 50)

```bash
sudo apt install nodejs npm libglib2.0-bin
make install                # builds, copies to ~/.local/share/gnome-shell/extensions/
# log out and back in (Wayland cannot restart the shell)
make disable-ubuntu-dock    # gnome-extensions disable ubuntu-dock@ubuntu.com
make enable
journalctl -f -o cat /usr/bin/gnome-shell   # watch for errors while enabling
```

## Arch (to do)

- Nothing in the extension itself is Ubuntu-specific; only the two Makefile helper targets name `ubuntu-dock@ubuntu.com`.
- Same steps without the Ubuntu dock one: `sudo pacman -S nodejs npm glib2`, `make install`, log in again, `make enable`.
- Check that Arch's repos carry GNOME 50 first: `metadata.json` declares `"shell-version": ["50"]` only.

## How the page maps to the code

- `src/lib/model/dockModel.ts` holds the page's numbers, one constant per CSS rule (`CSS`, `FOCUS_TABLE`), and computes every box, margin and scale. `cssTransitions.ts` models Chromium's CSS transitions, including how it retargets one that is interrupted.
- `src/lib/dock.ts` is the controller; `dockView.ts` draws the model with St and Clutter actors. One `Clutter.Timeline` produces frames only while something moves (no polling). The pointer is read once per frame.
- `stylesheet.css` carries the page's colours, radii and type. The 5×5 dot and the 20×10 arrow are drawn with Cairo, because St rounds CSS lengths.
- Timing: the item margins take 0.2 s and the icon transform 0.3 s, both `cubic-bezier(0.25, 0.1, 0.25, 1)`. This is done by evaluating the curve per frame, not with `Clutter.Actor.ease`.

## Known differences from the page

- Background blur is rectangular (GNOME's `Shell.BlurEffect`), so a blurred patch shows past the rounded corners. There is a setting to turn it off.
- San Francisco is not on Linux: labels use the next font in the stack. Icons are the icon theme's, not the page's pictures. Show Apps is a light tile with the grid symbol.
- A hover that starts and is interrupted on the very next frame: Chromium answers either way depending on event timing. The model takes one answer; a fresh recording differed by under 1 px for one frame (see `tests/README.md`).
- `AGENTS.md` in the repo describes the old architecture (polling magnification, `dockManager.ts`, window previews) and is out of date.

## First things to check on a real session

1. The dock appears centred at the bottom, 20 px up, and Ubuntu's dock is off.
2. Hovering widens the dock and magnifies the icons like the page (x-axis margins, y-axis scale and lift).
3. The shell log shows no `macos-dock` errors when enabling, disabling and enabling again.
4. Click, middle-click and right-click work; the Bin opens the trash.
5. Settings (running apps, Show Apps, Bin, keep windows clear, blur) act at once.
