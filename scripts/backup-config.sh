#!/usr/bin/env bash
set -euo pipefail
umask 077
backup_root="${XDG_STATE_HOME:-$HOME/.local/state}/caelestia-ubuntu-backups"
mkdir -p "$backup_root"
backup_file="$backup_root/config-$(date +%Y%m%d-%H%M%S)-$$.tar.gz"
entries=()
for item in .config/hypr .config/caelestia .config/foot .config/fish .config/starship.toml .config/gtk-3.0 .config/gtk-4.0 .config/xdg-desktop-portal .config/systemd/user/xdg-desktop-portal-hyprland.service; do
    if [[ -e "$HOME/$item" ]]; then entries+=("$item"); fi
done
if (( ${#entries[@]} == 0 )); then
    printf 'Nenhuma configuração existente para salvar.
'
    exit 0
fi
tar -czf "$backup_file" -C "$HOME" -- "${entries[@]}"
printf 'Backup: %s
' "$backup_file"
du -h "$backup_file"
