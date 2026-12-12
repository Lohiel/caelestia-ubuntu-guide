# Recovery and maintenance

## Return to GNOME

Save your work and select **Ubuntu** in GDM when starting another session. If Hyprland is stuck, switch to a TTY with Ctrl+Alt+F3. Ending the current session loses unsaved work; avoid killing unrelated processes.

## Nix rollback

```bash
nix --extra-experimental-features 'nix-command flakes' profile history
nix --extra-experimental-features 'nix-command flakes' profile rollback
```

Rollback restores a previous profile generation, not files under `~/.config`. Root and user profiles are separate; check which profile owns each package. The original machine kept the previous Shell at priority 5 and the fixed version at priority 4 (lower numbers win). A fresh installation may have only one version. Restart the Shell from a Hyprland terminal after rollback.

## Restore configuration

List archive contents first with `tar -tzf BACKUP_PATH`. Extract into a temporary directory, compare, and restore only the necessary files. Do not overwrite the whole home directory. Preserve changes made after the backup.

## Updates

Record versions and back up configuration first. Update related components together, review `flake.lock`, and perform a dry run. Confirm that the patch still applies using `git apply --check`. An upstream update may fix the issue or make the patch incompatible. Do not copy another machine's `/nix/store` hashes as installation instructions.

Avoid `caelestia update` in this Ubuntu workflow: the general dotfiles update flow targets the Arch ecosystem. Use the package manager appropriate to each component's source, then validate the desktop again.

## Removal

Start a GNOME session and verify login, audio, and networking first. Remove only `/usr/share/wayland-sessions/caelestia.desktop` and `/usr/local/bin/caelestia-session` created by this guide. Inspect `nix profile list`, identify exact package names, and use `nix profile remove NAME` for the desired components in each profile where they were installed.

Archive Caelestia/Hyprland configuration instead of deleting preferences. Restore user portal services from the backup. Remove `/etc/tmpfiles.d/caelestia-nix-pam.conf` only when no remaining Shell depends on it. Never remove Ubuntu's `/usr/sbin/unix_chkpwd` helper. Keep Nix if other applications still use it.

Deleting old generations and collecting garbage removes rollback options. Review and authorize the loss of those generations first. Keep GNOME/GDM and Intel drivers during removal.
