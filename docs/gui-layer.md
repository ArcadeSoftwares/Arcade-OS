# Arcade Crystal — GUI Layer Integration Contract

This document defines the integration hook between the minimal `Arcade-OS` base ISO and **Arcade Crystal** (the custom Apple-inspired, minimal liquid-glass Wayland desktop environment built in a separate repository). No GUI components are implemented in this repository.

## 1. Packaging & Repository Delivery

- All GUI components ship as standard Arch `pacman` packages built into the **`arcade-local`** repository (`local-repo/` / configured in `Profile/pacman.conf`).
- Planned package names:
  - `arcade-compositor` — Wayland compositor
  - `arcade-shell` — Desktop shell / launcher / panel
  - `arcade-greeter` — Graphical greeter for `greetd`
- Packages will be added to `Profile/packages.x86_64` under the `# GUI Layer (arcade-local)` placeholder, along with `greetd` (replacing the temporary `cage` + `qt6-wayland` Calamares test harness and `getty@tty1` autologin).

## 2. Wayland Session Entry

- The compositor/shell package must install a standard FreeDesktop Wayland session file at:
  - `/usr/share/wayland-sessions/arcade.desktop`
- This file provides the `Exec=` command and session metadata consumed by `greetd` (or any Wayland-capable display manager).

## 3. Display Manager (`greetd`) Configuration

- The greeter / session integration uses `greetd` configured via:
  - `/etc/greetd/config.toml`
- When the GUI layer is enabled:
  - `greetd.service` will be enabled in `Profile/airootfs/etc/systemd/system/`.
  - The temporary `getty@tty1.service.d/autologin.conf` and `/usr/local/bin/arcade-install` (`cage` wrapper) will be removed/replaced by the `arcade-greeter` and `arcade-compositor` session flow.
