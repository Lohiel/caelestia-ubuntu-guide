# Problems encountered and fixes

## Freezing during builds

The original installation experienced high memory pressure, unresponsive applications, and GNOME event delays exceeding 27 seconds. Correlate sysstat and journal records before attributing every failure solely to Nix. Mitigations included limiting parallelism, preferring binary substitutes, limiting daemon RAM/swap, and checking disk space before proceeding. See INSTALL.md.

Avoid aggressive garbage collection while you still need rollback generations. Keep GNOME/GDM available during diagnosis.

## Duplicate ZRAM managers

Investigate before changing anything:

```bash
systemctl status zramswap.service systemd-zram-setup@zram0.service --no-pager
systemctl is-enabled zramswap.service systemd-zram-setup@zram0.service
systemctl cat zramswap.service systemd-zram-setup@zram0.service
zramctl
swapon --show
```

Inspect `/etc/default/zramswap`, `/etc/systemd/zram-generator.conf`, and their `.conf.d` directories. zram-tools and zram-generator may compete for the same device. Select one manager with a backup and explicit authorization; do not run `swapoff` under memory pressure. Confirming startup after cleanup requires an authorized reboot. That reboot confirmation remained pending in this project's recorded history.

## Session missing from GDM

Place the launcher in `/usr/local/bin` with mode 0755 and the desktop entry with mode 0644. GDM must be able to access `TryExec` without traversing a private home directory. Keep the Ubuntu session available for recovery.

## CLI exits with status 255 when opening Nexus

Run `caelestia-shell list --all -j`. If the running session uses a different `/nix/store/...` path, the CLI may be looking for another package version's instance. After updating the profile, restart the Shell from a Hyprland terminal. This revision includes Nexus; an IPC failure does not mean the settings UI is absent.

## Correct password cannot unlock the screen

Nix PAM expected `/run/wrappers/bin/unix_chkpwd`, which was missing on Ubuntu. The original authentication file also contained faillock settings incompatible with the local adaptation. The patch uses `auth required pam_unix.so` in the Shell's private PAM service and a tmpfiles link to Ubuntu's helper.

This is **not equivalent to Ubuntu's complete login PAM policy**. It is a local-password adaptation without the original additional faillock policy. Review it separately for centralized accounts, attempt limits, or MFA requirements. Do not edit `/etc/pam.d/common-auth` or add setuid permissions to Nix binaries.

Check the native helper with `stat /usr/sbin/unix_chkpwd`, then install the root-owned example:

```bash
sudo install -m 0644 examples/caelestia-nix-pam.conf /etc/tmpfiles.d/caelestia-nix-pam.conf
sudo systemd-tmpfiles --create /etc/tmpfiles.d/caelestia-nix-pam.conf
readlink -f /run/wrappers/bin/unix_chkpwd
```

Intermediate directories must belong to root and must not be writable by ordinary users. The destination must be Ubuntu's maintained helper. On the original machine, the owner confirmed both a terminal PAM test and an actual Super+L unlock. Keep a TTY and recovery session available before testing another installation. This repository does not collect passwords or install a credential-recording test tool.

## Magenta and black squares in the file picker

This dialog belongs to Caelestia, not Nautilus. Upstream Hyprland configuration selected `qtengine`, but the available Qt runtime lacked that plugin. Using the existing `gtk3` plugin fixed folder icons. File icons still failed through the `Quickshell.iconPath` provider with a fallback.

The confirmed workaround is the QML patch: ordinary files use `Image` with the corresponding SVG under `/usr/share/icons/Papirus-Dark/64x64/mimetypes/`, falling back to an existing generic icon when necessary. Folders and image previews retain their display paths. These icons already existed in the host's theme; no icon download was needed.

The patch requires **Papirus-Dark and those paths to exist**. For Adwaita, Yaru, or another theme, adapt icon resolution before applying it. The workaround does not automatically discover every theme selected in Files.

Theme inheritance overrides under `~/.local/share/icons` and `~/.icons` did not resolve the issue and were removed. Installing Breeze was canceled; it is not required for this solution.

## Missing acceleration after a Shell restart

Restart from the Hyprland session's terminal. GNOME or remote terminals may have a different WAYLAND_DISPLAY and library environment. Starting from outside the session caused EGL failures during diagnosis; restarting from the correct terminal restored rendering. Do not permanently force software rendering as a workaround.
