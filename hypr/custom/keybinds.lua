-- Keep number shortcuts and send-to-workspace shortcuts absolute across displays.
function workspace_in_group(i)
    return i
end

-- Use Super+T for the terminal and remove the Super+Enter shortcut.
hl.unbind("SUPER + Return")
hl.unbind("SUPER + T")
hl.bind("SUPER + T", hl.dsp.exec_cmd(
    "~/.config/hypr/hyprland/scripts/launch_first_available.sh " ..
    "'kitty -1' 'foot' 'alacritty' 'wezterm' 'konsole' 'kgx' 'uxterm' 'xterm'"),
    { description = "App: Terminal" })

-- Use physical number-row keys so Shift does not turn 1-0 into symbols.
local numberRowKeycodes = { 10, 11, 12, 13, 14, 15, 16, 17, 18, 19 }
for i = 1, 10 do
    hl.bind("SUPER + SHIFT + code:" .. numberRowKeycodes[i], function()
        hl.dispatch(hl.dsp.window.move({ workspace = i, follow = false }))
    end, { description = "Window: Send to workspace " .. i })
end

hl.bind("CTRL+SUPER+Slash",
    hl.dsp.exec_cmd("xdg-open ~/.config/illogical-impulse/config.json"),
    { description = "Edit shell config" })

hl.bind("CTRL+SUPER+ALT+Slash",
    hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"),
    { description = "Edit user keybinds" })

-- Do not open search when Super is pressed by itself. Super+Tab keeps the
-- default overview/search binding from hyprland/keybinds.lua.
hl.unbind("SUPER + SUPER_L")
hl.unbind("SUPER + SUPER_R")

-- Call end4's lock module directly, including when logind forwarding fails.
hl.unbind("SUPER + L")
hl.bind("SUPER + L",
    hl.dsp.exec_cmd("qs -c ii ipc call lock activate || (pidof hyprlock || hyprlock)"),
    { description = "Session: Lock" })

-- Use the recording script directly, matching the previous behavior.
local recordScript = "$HOME/.config/quickshell/$qsConfig/scripts/videos/record.sh"
hl.unbind("SUPER + SHIFT + R")
hl.bind("SUPER + SHIFT + R",
    hl.dsp.exec_cmd(recordScript),
    { locked = true, description = "Utilities: Record region (no sound)" })

hl.unbind("SUPER + ALT + R")
hl.bind("SUPER + ALT + R",
    hl.dsp.exec_cmd(recordScript),
    { locked = true })

-- The local Ollama backend was deliberately removed in the old setup.
hl.unbind("SUPER + SHIFT + ALT + mouse:273")
hl.bind("SUPER + SHIFT + ALT + mouse:273",
    hl.dsp.exec_cmd(
        "notify-send --app-name='Text selection query' --expire-time=10000 " ..
        "'Local AI unavailable' 'The local text-selection backend has been removed.'"
    ),
    { description = "Utilities: Local AI unavailable" })
