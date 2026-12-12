# Installation, step by step

Run command blocks in Bash as your normal user unless `sudo` is shown. Stop if a step fails validation. This guide has not been executed from scratch in a clean VM; the validation record identifies confirmed results.

## 1. Audit before installing

```bash
cat /etc/os-release
uname -r
lscpu
lspci -nnk
free -h
swapon --show
zramctl
df -h / /nix 2>/dev/null
cat /proc/cmdline
systemctl status gdm3 --no-pager
ls /usr/share/wayland-sessions /usr/share/xsessions
```

The reference laptop uses Intel/i915. Reassess graphics integration on AMD or NVIDIA before using this recipe. Do not copy `i915`, `nomodeset`, `acpi`, or power management kernel parameters from another machine.

If sysstat already collects activity, inspect `ls /var/log/sysstat`, then run `sar -r -f FILE`, `sar -S -f FILE`, `sar -u -f FILE`, and `sar -W -f FILE` against a recorded file. Without earlier collection, historical data cannot be recovered retroactively. Also inspect `journalctl -b -1 -k` and `journalctl -b -1 -p warning`. Review logs for personal information before publishing them.

Check `apt-cache policy sysstat` before installing the collector. Enabling it now will not recover measurements from an earlier freeze.

## 2. Back up relevant configuration

```bash
bash scripts/backup-config.sh
```

The script saves related configuration with restrictive permissions. It excludes pictures, documents, shell history, and passwords. Backup size depends on existing configuration: check the printed size and `df -h /`.

Keep GNOME and GDM. Inventory dependencies and obtain explicit authorization before removing XFCE, LightDM, or another desktop.

## 3. Ubuntu packages

Check package candidates and simulate installation:

```bash
apt-cache policy nix-bin nix-setup-systemd git foot fish nautilus papirus-icon-theme
sudo apt-get --simulate install nix-bin nix-setup-systemd git foot fish nautilus papirus-icon-theme wl-clipboard cliphist fuzzel grim slurp swappy hyprpicker pavucontrol brightnessctl xdg-desktop-portal-gtk mesa-utils
```

If a package is unavailable for your Ubuntu release, stop and resolve its source instead of adding arbitrary PPAs. This list covers the main path; optional applications in the dotfiles manifest have their own dependencies.

Review the additional disk usage, then run the same installation command without `--simulate`. Check existing PipeWire, WirePlumber, NetworkManager, and Bluetooth services before considering reinstallation; working GNOME services can be reused.

## 4. Limit Nix resource use and plan disk space

Back up `/etc/nix/nix.conf`. Edit it with `sudoedit`, preserving other settings:

```ini
max-jobs = 1
cores = 2
```

Restart `nix-daemon.service` only when no other build is running. The following commands enable experimental features per invocation; enabling them globally is optional.

On machines with limited memory, consider a temporary daemon limit:

```bash
sudo systemctl set-property --runtime nix-daemon.service MemoryMax=3G MemorySwapMax=1G
systemctl show nix-daemon.service -p MemoryMax -p MemorySwapMax
```

These limits reduce risk but do not guarantee responsiveness. A build may fail when it reaches the memory limit. `--runtime` settings disappear after reboot. Check local cgroup/systemd support. Do not change swap services at this stage.

The original machine had only 15–17 GiB free at one point. That is an observation, not a guaranteed minimum requirement: dependencies and sources change. A Nix dry run estimates downloads, but does not cover peak temporary build space. Do not compile if the remaining margin is too small.

Keep another terminal open during installation:

```bash
watch -n 2 'free -h; swapon --show; df -h /; cat /proc/pressure/memory'
```

Use `vmstat 2` to inspect CPU activity, I/O waits, and swapping. Interrupt the build if the desktop becomes unresponsive or memory pressure keeps rising.

## 5. Compatible Hyprland and portal

Use the nixpkgs snapshot that supplied Hyprland 0.57.2 and portal 1.5.0:

```bash
nix --extra-experimental-features 'nix-command flakes' build --dry-run github:NixOS/nixpkgs/aa994752b268#hyprland github:NixOS/nixpkgs/aa994752b268#xdg-desktop-portal-hyprland
```

If the plan includes compiling large dependencies, stop and assess binary availability in official caches. Do not enable unknown caches. After reviewing the plan:

```bash
nix --extra-experimental-features 'nix-command flakes' profile add github:NixOS/nixpkgs/aa994752b268#hyprland github:NixOS/nixpkgs/aa994752b268#xdg-desktop-portal-hyprland
```

`profile install` is the older name for `profile add`. Check `nix profile --help` for your installed version.

## 6. Fetch sources and apply local fixes

From this guide's checkout, set `GUIDE` to its absolute path:

```bash
GUIDE="$PWD"
mkdir -p "$HOME/.local/src/caelestia-ubuntu"
cd "$HOME/.local/src/caelestia-ubuntu"
git clone https://github.com/caelestia-dots/shell.git shell
git -C shell checkout df1bf2a5d204d636461ab0cb6d399f49b39c139f
git -C shell apply --check "$GUIDE/patches/ubuntu.patch"
git -C shell apply "$GUIDE/patches/ubuntu.patch"
git clone https://github.com/caelestia-dots/caelestia.git dots
git -C dots checkout 66125ba4c71072fe1a290f40c9656b7917b7a8c9
```

The patch changes local lock screen authentication and file picker icons. Read [the explanation](TROUBLESHOOTING.md) before applying it. It is not a universal fix for every installation.

The official `flake.lock` pins Quickshell, Qt, and the CLI. Do not run `nix flake update` at this stage.

```bash
nix --extra-experimental-features 'nix-command flakes' build --dry-run ./shell#with-cli
nix --extra-experimental-features 'nix-command flakes' build --option max-jobs 1 --option cores 2 --out-link result-shell ./shell#with-cli
nix --extra-experimental-features 'nix-command flakes' profile add ./result-shell
```

A fresh machine may need to compile Quickshell: a fully binary installation is not guaranteed. During the final fix on the original machine, only the Shell was rebuilt offline in about six seconds because its dependencies already existed.

## 7. Dotfiles and fonts

Read `dots/manifest.toml`: each component declares packages and files. The automatic installer depends on Arch. Deploy components manually after backing up.

```bash
mkdir -p "$HOME/.config/caelestia"
# Run only if ~/.config/hypr does not already exist.
test ! -e "$HOME/.config/hypr" && cp -a dots/hypr "$HOME/.config/hypr"
```

Compare and merge an existing profile instead of overwriting it. Apply the same rule to `foot`, `btop`, Fish, and Starship. Changing Fish/Starship is optional and also affects terminals opened in GNOME.

This guide provides `hypr-vars.lua`, `hypr-user.lua`, and `shell.json` examples. Copy them into `~/.config/caelestia` only if those files do not exist; otherwise merge the options. In `shell.json`, replace `~/Imagens/Wallpapers` with the output of `xdg-user-dir PICTURES` followed by `/Wallpapers`. `Imagens` is the actual Portuguese directory name used on the reference machine, not a requirement for English installations.

For Foot, check `fc-match 'JetBrains Mono Nerd Font'`. The configured font must match an installed font. Fonts packaged in the Shell's Nix runtime are not automatically installed for every Ubuntu application. Check `fc-list` and the manifest before selecting an alternative. Run `foot --check-config` and address options unsupported by your native Foot version. The original setup removed the unrecognized `gamma-correct-blending` and `alpha-mode` options.

## 8. Intel graphics and nixGL

Keep the native `i915` driver. Use `lspci -k`, `hyprctl systeminfo` inside the session, and logs to verify rendering. nixGL bridges Nix graphics libraries to the host; it does not replace kernel modules.

```bash
nix --extra-experimental-features 'nix-command flakes' build --dry-run github:nix-community/nixGL/4306ae1d15adf3d386f1462b330d4f2648404711#nixGLDefault
nix --extra-experimental-features 'nix-command flakes' profile add github:nix-community/nixGL/4306ae1d15adf3d386f1462b330d4f2648404711#nixGLDefault
```

On the original machine, `start-hyprland` already started with graphics acceleration through GDM. If your host reports EGL failures, test `nixGL start-hyprland` from a TTY and consult the official documentation. Validate the renderer and logs before making a wrapper permanent. Do not force software rendering as a performance fix. Do not copy graphics variables from a GNOME session into another Wayland session.

## 9. GDM session

Review executable paths, then install the examples:

```bash
sudo install -m 0755 "$GUIDE/examples/caelestia-session" /usr/local/bin/caelestia-session
sudo install -m 0644 "$GUIDE/examples/caelestia.desktop" /usr/share/wayland-sessions/caelestia.desktop
```

The launcher searches the user profile before the system profile. Verify `command -v start-hyprland` as the target user. GDM's `TryExec` must point to an executable GDM can access; placing it inside a private home directory can hide the session.

Save your work, log out, and select **Caelestia (Hyprland)** using GDM's session gear. A reboot or display manager replacement is not required.

## 10. PAM, portals, and functional testing

Before locking for the first time, follow the PAM section in [troubleshooting](TROUBLESHOOTING.md). Validate authentication while keeping a recovery path available.

Inside Hyprland, import the environment into D-Bus/systemd using the example hook. The portal should come from the same package baseline as the compositor. Inspect `nix profile list` and locate `libexec/xdg-desktop-portal-hyprland` in the installed package. Replace the placeholder in `examples/xdg-desktop-portal-hyprland.service.in` with that actual package path before installing it as a user service. Do not install the literal placeholder.

If the main portal service cannot discover the backend, also expose the package's `share/xdg-desktop-portal/portals/hyprland.portal` descriptor under the user's data directory. The backend name is `hyprland`. Use the desktop-specific `hyprland-portals.conf` example, preserving GNOME's portal selection. Do not force Hyprland globally for GNOME sessions.

```bash
systemctl --user daemon-reload
systemctl --user status xdg-desktop-portal xdg-desktop-portal-hyprland --no-pager
journalctl --user -b -u xdg-desktop-portal-hyprland --no-pager
wpctl status
nmcli device status
bluetoothctl show
brightnessctl info
```

Restart portal services only after importing the current session's environment. Test capture and browser screen sharing: an active service alone does not prove functionality. Test Wi-Fi, Bluetooth, audio, and suspend on the actual hardware. See the [validation matrix](VALIDATION.md).
