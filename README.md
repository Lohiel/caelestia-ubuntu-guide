<div align="center">

# Caelestia × Ubuntu

**Bring Caelestia's fluid desktop to Ubuntu with Hyprland.**

A practical path from GNOME to a customized Wayland desktop — with pinned versions, tested fixes, and a way back.

[![Ubuntu](https://img.shields.io/badge/Ubuntu-26.04_LTS-E95420?style=flat-square&logo=ubuntu&logoColor=white)](docs/INSTALL.md)
[![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-58E1FF?style=flat-square)](https://github.com/hyprwm/Hyprland)
[![Nix](https://img.shields.io/badge/Nix-pinned_dependencies-5277C3?style=flat-square&logo=nixos&logoColor=white)](docs/INSTALL.md#4-limit-nix-resource-use-and-plan-disk-space)
[![License](https://img.shields.io/badge/License-GPL--3.0-A6DA95?style=flat-square)](LICENSE)

[**Installation guide**](docs/INSTALL.md) · [**Customization**](docs/CONFIGURATION.md) · [**Shortcuts**](docs/SHORTCUTS.md) · [**Troubleshooting**](docs/TROUBLESHOOTING.md)

</div>

[![Caelestia dashboard on Ubuntu with calendar, weather, media controls, and a vertical desktop bar](assets/screenshots/dashboard.png)](assets/screenshots/dashboard.png)

<p align="center"><em>A real Ubuntu session: the Caelestia dashboard, media controls, calendar, and Ubuntu logo.</em></p>

## See the desktop

All three screenshots come from the working setup documented here. Click an image to view it at full resolution.

### Desktop & Ubuntu identity

[![Caelestia desktop with a transparent Ubuntu logo, vertical workspace bar, and pink wallpaper palette](assets/screenshots/desktop.png)](assets/screenshots/desktop.png)

A transparent Ubuntu logo, vertical workspace bar, and a palette that follows the wallpaper.

### Wallpaper picker & dynamic colors

[![Caelestia wallpaper picker showing a landscape wallpaper and matching blue interface colors](assets/screenshots/wallpaper-picker.png)](assets/screenshots/wallpaper-picker.png)

Switch wallpapers from the launcher and let the `dynamic` scheme generate the matching colors.

## What you can build

| Feature | What this guide covers |
|---|---|
| **Official Caelestia components** | Shell, CLI, and dotfiles from upstream repositories |
| **Hyprland on Ubuntu** | A GDM session alongside your existing GNOME desktop |
| **A coordinated look** | Dynamic colors, wallpapers, dashboard, panels, and an Ubuntu logo without a background |
| **Everyday applications** | GNOME Files, a Zen shortcut, clipboard history, screenshots, and media controls |
| **Ubuntu-specific fixes** | Local-password lock screen authentication and file picker icons |
| **Controlled Nix builds** | Parallelism limits, binary cache checks, and resource monitoring |
| **Recovery you can follow** | Configuration backups, Nix rollback, maintenance, and removal |

## Start with the guide

```bash
git clone https://github.com/Lohiel/caelestia-ubuntu-guide.git
cd caelestia-ubuntu-guide
```

Read **[Installation, step by step](docs/INSTALL.md)** before changing your system. Start with the audit and backup, then follow the numbered stages. Command blocks use Bash; start `bash` first if your interactive shell is Fish.

This is a documented Ubuntu adaptation of official upstream components, not an official Caelestia distribution or a one-command installer.

## Find what you need

| Guide | Use it for |
|---|---|
| [Install](docs/INSTALL.md) | Audit → backup → Nix → Hyprland → Shell → GDM → portals |
| [Customize](docs/CONFIGURATION.md) | Nexus, wallpapers, dynamic colors, keyboard, touchpad, Files, and Zen |
| [Learn the shortcuts](docs/SHORTCUTS.md) | Applications, windows, workspaces, special workspaces, captures, and media |
| [Fix a problem](docs/TROUBLESHOOTING.md) | Build freezes, ZRAM conflicts, PAM, missing icons, and IPC |
| [Recover or remove](docs/RECOVERY.md) | Return to GNOME, restore configuration, roll back, or uninstall |
| [Check the evidence](docs/VALIDATION.md) | Confirmed results and tests still pending |

## Why this setup uses Nix

The pinned Caelestia dotfiles use `hyprland.lua`. Hyprland 0.53.3, available in the audited Ubuntu installation, does not support that configuration. The working baseline uses **Hyprland 0.57.2**, **Quickshell 0.3.2**, and **Qt 6.12.0** through Nix, with the Shell's lock file keeping related dependencies together.

The Ubuntu kernel and its native graphics driver remain in place. Nix supplies the desktop's userspace components. See the [graphics integration section](docs/INSTALL.md#8-intel-graphics-and-nixgl) for the Intel path and the limits of the reference setup.

## What has been tested?

The owner confirmed the GDM session, keyboard and touchpad adjustments, local-password unlocking, wallpaper selection, and the corrected file picker icons. The `dynamic` color scheme was also verified through the CLI.

**The complete guide has not yet been reproduced on a clean machine.** Screen sharing, suspend/resume, Bluetooth, and other hardware features still need a complete final validation pass. Read the [validation matrix](docs/VALIDATION.md) for the exact scope. The baseline was checked on **December 12, 2026**.

An earlier unrestricted build caused a severe desktop freeze. Follow the documented memory and parallelism limits, inspect dry runs, and leave room for temporary build files. The PAM workaround targets local-password authentication; review its [security limitations](docs/TROUBLESHOOTING.md#correct-password-cannot-unlock-the-screen) before using it.

## Help make the guide better

If this helps you build your desktop, a **star** makes the project easier for others to discover.

Tried it on another Ubuntu installation? [Share a setup report](https://github.com/Lohiel/caelestia-ubuntu-guide/issues/new?template=setup-report.yml) with the revisions you used and the checks that passed. Found a broken step? [Report it](https://github.com/Lohiel/caelestia-ubuntu-guide/issues/new?template=bug-report.yml). Contributions that improve reproducibility are especially useful; see [CONTRIBUTING.md](CONTRIBUTING.md).

## Built on upstream work

The desktop shown here is made possible by the people behind [Caelestia Shell](https://github.com/caelestia-dots/shell), [the official dotfiles](https://github.com/caelestia-dots/caelestia), [Caelestia CLI](https://github.com/caelestia-dots/cli), [Hyprland](https://github.com/hyprwm/Hyprland), and [nixGL](https://github.com/nix-community/nixGL).

Additional references: [Hyprland on other distributions with Nix](https://wiki.hypr.land/Nix/Hyprland-on-other-distros/) · [Nix configuration](https://nix.dev/manual/nix/stable/command-ref/conf-file.html).

Documentation and patches are distributed under [GPL-3.0](LICENSE). Screenshot artwork and third-party assets retain their respective owners' rights; see [credits and screenshot notes](NOTICE.md).
