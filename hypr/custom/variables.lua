browser = "~/.config/hypr/hyprland/scripts/launch_first_available.sh " ..
    "'google-chrome-stable' '/home/wsad1/.local/bin/zen-browser' '/home/wsad1/.local/bin/firefox' " ..
    "'brave' 'chromium' 'microsoft-edge-stable' 'opera' 'librewolf'"

-- Prefer Zed for Super+C, matching the pre-Lua configuration.
codeEditor = "~/.config/hypr/hyprland/scripts/launch_first_available.sh " ..
    "'zed' 'zeditor' 'zedit' 'code' 'codium' 'cursor' 'antigravity' " ..
    "'kate' 'gnome-text-editor' 'emacs' " ..
    "'command -v nvim && kitty -1 nvim' " ..
    "'command -v micro && kitty -1 micro'"
