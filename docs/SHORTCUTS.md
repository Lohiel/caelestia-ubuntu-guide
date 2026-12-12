# Complete shortcut reference

Super means the Windows key. These are the installed revision's configured shortcuts, with Files and Zen selected as application overrides.

| Shortcut | Action |
|---|---|
| Super | Launcher |
| Super+S | Show/hide the special workspace; hides another special workspace if one is open |
| Super+M / D / R | Music / communication / tasks workspaces |
| Ctrl+Shift+Esc | btop system monitor |
| Super+T / W / E / C | Terminal / Zen / Files / editor |
| Super+Q / F | Close window / fullscreen |
| Super+Alt+F | Maximize with borders |
| Super+Alt+Space | Toggle floating window |
| Super+P | Pin/unpin window |
| Super+arrow | Focus a window in that direction |
| Super+Shift+arrow | Move a window in that direction |
| Super+Z or Super+left-button drag | Drag window |
| Super+X or Super+right-button drag | Resize window |
| Super+1…0 | Switch to workspace 1…10 |
| Super+Alt+1…0 | Move window and follow it |
| Super+Shift+1…0 | Move window without following |
| Super+N / K | Notifications / panels |
| Super+L | Lock |
| Super+Shift+L | Suspend with this profile |
| Super+Alt+L | Restore Shell and lock screen |
| Ctrl+Alt+Delete | Session/power menu |
| Super+V | Clipboard history |
| Super+Alt+V | Delete clipboard history items |
| Ctrl+Shift+Alt+V | Paste most recent item |
| Super+. | Emoji picker |
| Print | Screenshot |
| Super+Shift+S | Screenshot with frozen screen |
| Super+Shift+Alt+S | Region screenshot |
| Ctrl+Alt+R | Screen recording |
| Super+Alt+R | Recording with audio |
| Super+Shift+Alt+R | Region recording |
| Super+Shift+C | Color picker |
| Ctrl+Super+Alt+R | Restart Shell |
| Ctrl+Super+Shift+R | Stop Shell |
| Super+Alt+F12 | Send test notification |

Music, communication, and task shortcuts depend on installed applications. Upstream configuration attempts to use Spotify/spicetify, Discord, and Todoist, among others; pressing a shortcut does not install them.

The reference below preserves **every declared alias**, including groups, resizing, media, and special workspaces. `Comma` means the comma key, `Period` the period key, `Backslash` the backslash key, `Equal` the equals key, `Minus` the minus key, and `mouse_up/down` mouse wheel scrolling.

```lua
    -- Modifier only, the actual binds will be mod + 0-9. These should be strings and not arrays.
    kbGoToWs                   = "SUPER",
    kbGoToWsGroup              = "CTRL + SUPER",
    kbMoveWinToWs              = "SUPER + ALT",
    kbMoveWinToWsSilent        = "SUPER + SHIFT",
    kbMoveWinToWsGroup         = "CTRL + SUPER + ALT",

    -- All the following binds can be either an array of binds to bind multiple keys, or a single string.

    -- Workspaces
    kbMoveWinToWsSpecial       = { "SUPER + ALT + S", "CTRL + SUPER + SHIFT + Up" },
    kbMoveWinFromWsSpecial     = "CTRL + SUPER + SHIFT + Down",
    kbMoveWinToWsNext          = { "SUPER + ALT + mouse_down", "SUPER + ALT + Page_Down", "CTRL + SUPER + SHIFT + Right" },
    kbMoveWinToWsPrev          = { "SUPER + ALT + mouse_up", "SUPER + ALT + Page_Up", "CTRL + SUPER + SHIFT + Left" },
    kbNextWs                   = { "SUPER + mouse_down", "CTRL + SUPER + Right", "SUPER + Page_Down" },
    kbPrevWs                   = { "SUPER + mouse_up", "CTRL + SUPER + Left", "SUPER + Page_Up" },
    kbNextWsGroup              = "CTRL + SUPER + mouse_down",
    kbPrevWsGroup              = "CTRL + SUPER + mouse_up",

    -- Window Group
    kbWindowCycleNext          = "ALT + TAB",
    kbWindowCyclePrev          = "SHIFT + ALT + TAB",
    kbWindowGroupCycleNext     = "CTRL + ALT + TAB",
    kbWindowGroupCyclePrev     = "CTRL + SHIFT + ALT + TAB",
    kbUngroup                  = "SUPER + U",
    kbToggleGroup              = "SUPER + Comma",
    kbGroupLockActive          = "SUPER + SHIFT + Comma",

    -- Window Actions
    kbWindowDecreaseWidth      = { "SUPER + Minus", "SUPER + ALT + Left" },
    kbWindowIncreaseWidth      = { "SUPER + Equal", "SUPER + ALT + Right" },
    kbWindowDecreaseHeight     = { "SUPER + SHIFT + Minus", "SUPER + ALT + Up" },
    kbWindowIncreaseHeight     = { "SUPER + SHIFT + Equal", "SUPER + ALT + Down" },

    kbMoveWindow               = "SUPER + Z",
    kbResizeWindow             = "SUPER + X",
    kbCenterWindow             = "CTRL + SUPER + Backslash",
    kbNormalizeWindow          = "CTRL + SUPER + ALT + Backslash",
    kbWindowPip                = "SUPER + ALT + Backslash",
    kbPinWindow                = "SUPER + P",
    kbWindowFullscreen         = "SUPER + F",
    kbWindowBorderedFullscreen = "SUPER + ALT + F",
    kbToggleWindowFloating     = "SUPER + ALT + Space",
    kbCloseWindow              = "SUPER + Q",

    -- Special workspaces toggles
    kbSpecialWs                = "SUPER + S",
    kbSystemMonitorWs          = "CTRL + SHIFT + Escape",
    kbMusicWs                  = "SUPER + M",
    kbCommunicationWs          = "SUPER + D",
    kbTodoWs                   = "SUPER + R",

    -- Apps
    kbTerminal                 = "SUPER + T",
    kbBrowser                  = "SUPER + W",
    kbEditor                   = "SUPER + C",
    kbFileExplorer             = "SUPER + E",
    kbAudioSettings            = "CTRL + ALT + V",

    -- Utilities
    kbScreenshot               = "Print",
    kbScreenshotFreeze         = "SUPER + SHIFT + S",
    kbScreenshotRegion         = "SUPER + SHIFT + ALT + S",
    kbRecord                   = "CTRL + ALT + R",
    kbRecordSound              = "SUPER + ALT + R",
    kbRecordRegion             = "SUPER + SHIFT + ALT + R",
    kbColorPicker              = "SUPER + SHIFT + C",

    -- Media
    kbMediaToggle              = "CTRL + SUPER + Space",
    kbMediaNext                = "CTRL + SUPER + Equal",
    kbMediaPrev                = "CTRL + SUPER + Minus",
    kbMediaStop                = "CTRL + SUPER + Backspace",
    kbVolumeMute               = "SUPER + SHIFT + M",

    -- Misc
    kbLauncher                 = "SUPER + SUPER_L",
    kbSession                  = "CTRL + ALT + Delete",
    kbShowSidebar              = "SUPER + N",
    kbClearNotifs              = "CTRL + ALT + C",
    kbShowPanels               = "SUPER + K",
    kbLock                     = "SUPER + L",
    kbRestoreLock              = "SUPER + ALT + L",
    kbSleep                    = "SUPER + SHIFT + L",

    -- Clipboard and emoji picker
    kbClipboard                = "SUPER + V",
    kbClipboardDel             = "SUPER + ALT + V",
    kbClipboardPasteLatest     = "CTRL + SHIFT + ALT + V",
    kbEmoji                    = "SUPER + Period",

```

In addition to these variables, `hypr/hyprland/keybinds.lua` binds arrows, mouse buttons, hardware brightness/volume/microphone/media keys, restart/stop commands, and the test notification. Fn behavior depends on laptop firmware. These bindings apply to Hyprland; GNOME has its own shortcuts.
