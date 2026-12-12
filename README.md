# Caelestia on Ubuntu with Hyprland

An English guide based on a real installation on **Ubuntu 26.04.1 LTS**, using an **ASUS VivoBook X1504VA** with an Intel i5-1334U, Intel graphics/i915, and **6.9 GiB of usable RAM**.

The goal is to run the official Caelestia Shell, CLI, and dotfiles while keeping GNOME and GDM available for recovery. This repository is an independent Ubuntu adaptation, not an official Caelestia distribution.

**Status: the original installation works; the complete guide has not yet been reproduced on a clean machine.** Examples reflect the baseline checked on December 12, 2026. Read each step before running it. Commands target Bash; if you use Fish, start `bash` before following the command blocks.

## Start here

1. [Complete installation](docs/INSTALL.md): audit, backups, Nix, Hyprland, Shell, dotfiles, graphics, GDM session, and portals.
2. [Configuration](docs/CONFIGURATION.md): Nexus, wallpapers, dynamic colors, keyboard, touchpad, Files, and Zen.
3. [Complete configured shortcut reference](docs/SHORTCUTS.md).
4. [Troubleshooting](docs/TROUBLESHOOTING.md): freezes, ZRAM, PAM, icons, and IPC.
5. [Recovery, maintenance, and removal](docs/RECOVERY.md).
6. [What was actually validated](docs/VALIDATION.md).

## Why Nix?

The dotfiles at this revision use `hyprland.lua`. Hyprland 0.53.3, available in the audited Ubuntu installation, does not support this configuration. The working setup uses Hyprland 0.57.2, Quickshell 0.3.2, and Qt 6.12.0 through Nix. Shell components should come from the same flake and lock file; mixing Ubuntu Qt with Nix Qt libraries caused a linker error during diagnosis.

The kernel driver remains Ubuntu's native **i915**. Nix supplies userspace components, not a replacement kernel driver.

## Scope and limitations

- An unrestricted Nix build caused a severe freeze. Use `max-jobs = 1`, `cores = 2`, dry runs, and monitoring.
- Swap and ZRAM help but do not replace RAM. A memory limit can make a build fail.
- The PAM workaround was tested with a local password. It does not establish support for fingerprints, face recognition, LDAP, or organizational authentication policies.
- Do not run the Arch/pacman dotfiles installer on Ubuntu.
- This repository provides reviewed examples, not an automatic installer that overwrites personal configuration.

## Official sources

- [Caelestia Shell and configuration](https://github.com/caelestia-dots/shell)
- [Dotfiles and manifest](https://github.com/caelestia-dots/caelestia)
- [Caelestia CLI](https://github.com/caelestia-dots/cli)
- [Hyprland](https://github.com/hyprwm/Hyprland)
- [Hyprland on other distributions using Nix](https://wiki.hypr.land/Nix/Hyprland-on-other-distros/)
- [nixGL](https://github.com/nix-community/nixGL)
- [Nix configuration](https://nix.dev/manual/nix/stable/command-ref/conf-file.html)

Official links provide background; this recipe pins revisions to avoid silent changes. License: GPL-3.0, including patches derived from Caelestia. See [credits](NOTICE.md).
