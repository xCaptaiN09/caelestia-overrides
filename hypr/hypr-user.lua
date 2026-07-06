hl.bind("SUPER + S", hl.dsp.exec_cmd("localsend"))
hl.bind("SUPER + T", hl.dsp.exec_cmd("Telegram"))

hl.config({ cursor = { inactive_timeout = 10 } })

hl.on("hyprland.start", function()
    hl.exec_cmd("test -f $HOME/.local/state/caelestia/wallpaper-mode && ~/.local/bin/wallpaper-mode awww")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl plugin load ~/.config/hypr/plugins/hermes-hyprland.so")
end)
