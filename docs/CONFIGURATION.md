# Configuration and customization

Open **Nexus** inside the Hyprland session:

```bash
caelestia shell nexus open
```

You can also use `>settings` in the launcher opened with Super. Nexus includes wallpaper/style, panels, the bar, launcher, notifications, audio, network, and Bluetooth. Some advanced options are configured through files.

| File | Purpose |
|---|---|
| `~/.config/caelestia/shell.json` | Shell appearance, widgets, applications, and wallpapers |
| `~/.config/caelestia/hypr-vars.lua` | Applications, shortcuts, blur, rounding, borders, and gaps |
| `~/.config/caelestia/hypr-user.lua` | Laptop-specific settings and custom hooks |
| `~/.config/caelestia/monitors/OUTPUT/shell.json` | Per-monitor options |
| `~/.config/hypr/variables.lua` | Official defaults reference |

Prefer user override files to editing upstream defaults. This Hyprland revision uses Lua: translate `hyprland.conf` examples to the installed Lua API before using them.

## Keyboard and touchpad

The example uses the Brazilian `br` layout, sensitivity `0.3`, scroll factor `1.0`, and allows touchpad movement while typing. The owner confirmed these settings on the reference VivoBook; adapt them to your physical keyboard and preferences. Not every keyboard sold in Brazil uses the same layout.

After editing, run `hyprctl reload` **from a Hyprland terminal** and check `hyprctl configerrors` if supported by your version.

## Files and browser

In `hypr-vars.lua`, `fileExplorer = "nautilus"` makes Super+E open GNOME Files. For Zen Flatpak, use `browser = "flatpak run app.zen_browser.zen"`. Verify `flatpak info app.zen_browser.zen` first; this guide does not install the browser. This shortcut does not change the global default browser.

The Shell can also use `general.apps.explorer = ["nautilus", "--new-window"]` in JSON to open directories with Files.

## Wallpapers and colors

```bash
PICTURES_DIR="$(xdg-user-dir PICTURES)"
mkdir -p "$PICTURES_DIR/Wallpapers"
```

Set `paths.wallpaperDir` in `shell.json` to that directory. Keep existing images in the old directory until you have copied and checked them. Add PNG/JPG/WebP files and open `>wallpaper` in the launcher. If the picker still shows the old directory, restart only the Shell from the Hyprland session's terminal:

```bash
caelestia shell -r -d
```

Do not restart the Shell from a remote or GNOME terminal by copying only WAYLAND_DISPLAY: the session and graphics integration require additional environment variables.

```bash
caelestia scheme set -n dynamic
caelestia scheme get -n
```

The result should be `dynamic`. Themes such as Catppuccin use a fixed palette. `>variant ` changes the color generation algorithm. `services.smartScheme` controls automatic light/dark selection based on the wallpaper; it is separate from selecting the `dynamic` scheme.

## Ubuntu logo and resource use

The transparent Ubuntu logo used here is `/usr/share/icons/hicolor/scalable/places/ubuntu_badge-symbolic.svg`, if present. Set `general.logo` to its path. No new image is needed.

The example uses one blur pass with size 6. The JSON example disables Shell transparency and clock seconds. These are preferences, not benchmark results. Keep `power-profiles-daemon`, avoid duplicate power management services, and compare consumption under the same workload before claiming improvements.
