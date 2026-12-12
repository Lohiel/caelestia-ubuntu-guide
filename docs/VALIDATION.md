# Validation and limitations

| Item | Evidence from the original machine |
|---|---|
| Ubuntu 26.04.1, Intel/i915, RAM, and swap | Local audit |
| Caelestia session through GDM | Owner logged in and used it |
| Brazilian keyboard and touchpad | Owner confirmed both worked well |
| Local-password PAM | Terminal test and real unlock confirmed |
| Wallpapers under Imagens/Wallpapers | Five files returned through IPC; visual confirmation |
| Dynamic colors | CLI returned `dynamic`; each visual transition was not formally measured |
| Fixed file icons | Owner confirmed all icons were normal; fixed package activated in profile |
| Files on Super+E, Zen on Super+W | Configuration and executables checked; each keystroke not formally recorded |
| Single ZRAM manager after reboot | Pending: owner chose to continue without rebooting |
| Screen sharing | Functional test needed; service presence does not prove capture works |
| Bluetooth, audio, Wi-Fi, brightness, suspend | Components detected; final functional validation was not recorded for every feature |
| Performance/battery | No controlled comparative benchmark |
| Complete guide on a clean VM | Pending |

## Checklist for another machine

- GNOME login and GDM remain available.
- Hyprland starts with GPU rendering and no configuration errors.
- Super+E/W/T work; keyboard layout and touchpad suit the hardware.
- Wallpapers appear, `dynamic` is active, and selecting another image changes the palette.
- Nexus and the file picker open with normal icons.
- The correct password unlocks; an incorrect password does not.
- Speakers, microphone, Bluetooth headset, Wi-Fi, and brightness work.
- Suspend/resume restores display, audio, and networking.
- The browser shares a monitor/window and ends capture correctly.
- ZRAM and swap have no competing managers after an authorized reboot.
- Rollback instructions have been checked and a backup exists.

Review logs for personal names, paths, networks, tokens, and other private information before posting an issue.
