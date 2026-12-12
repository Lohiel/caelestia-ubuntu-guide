hl.env("QT_QPA_PLATFORMTHEME", "gtk3")

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP XDG_DATA_DIRS PATH")
    -- Choose exactly one installed polkit agent. On the reference VivoBook:
    hl.exec_cmd("/usr/libexec/polkit-mate-authentication-agent-1")
end)

hl.config({
    input = {
        kb_layout = "br",
        sensitivity = 0.3,
        touchpad = { disable_while_typing = false, scroll_factor = 1.0 },
    },
})
