# Sleep Blocker

A small KDE Plasma 6 widget that lets you manually block system sleep and screen locking with a single click — handy for long downloads, presentations, or builds.

## Features

- One click on the panel icon toggles blocking on/off
- Inhibits both **sleep/suspend** (`org.freedesktop.PowerManagement.Inhibit`) and **screen locking / screensaver** (`org.freedesktop.ScreenSaver`)
- Icon and tooltip reflect the current state; the widget becomes active in the system tray while blocking
- Also available as a switch in the expanded view and via the right-click context menu
- Inhibitions show up in Plasma's power management applet with the reason "Manually blocked via Sleep Blocker"

## Requirements

- KDE Plasma 6.0 or newer

## Installation

### From source

```bash
git clone https://github.com/floholz/plasma-sleep-blocker.git
cd plasma-sleep-blocker
kpackagetool6 --type Plasma/Applet --install .
```

To update later, use `--upgrade .` instead of `--install .`.

### Development install

`install.sh` symlinks the repository into `~/.local/share/plasma/plasmoids/`, so edits take effect after restarting Plasma:

```bash
./install.sh
kquitapp6 plasmashell && kstart plasmashell
```

## Usage

Add **Sleep Blocker** to your panel or system tray (right-click the panel → *Add or Manage Widgets*), then click the icon to toggle blocking.

Blocking is not persisted: it is released when you toggle it off, log out, or Plasma restarts.

## Uninstall

```bash
kpackagetool6 --type Plasma/Applet --remove org.kde.plasma.sleepblocker
```

## License

[MIT](LICENSE)
