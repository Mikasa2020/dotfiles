#!/bin/sh

# A nested Sway session can share the user's Fcitx5 process with its host.
# In that case, attach Sway's Wayland display to the existing process.
if pgrep -u "$(id -u)" -x fcitx5 >/dev/null; then
    [ -n "${WAYLAND_DISPLAY:-}" ] || exit 1
    for attempt in 1 2 3 4 5 6 7 8 9 10; do
        debug_info=$(busctl --user call org.fcitx.Fcitx5 /controller \
            org.fcitx.Fcitx.Controller1 DebugInfo 2>/dev/null)
        case "$debug_info" in
            *"Group [wayland:${WAYLAND_DISPLAY}]"*) exit 0 ;;
        esac
        if busctl --user call org.fcitx.Fcitx5 /controller \
            org.fcitx.Fcitx.Controller1 OpenWaylandConnection \
            s "$WAYLAND_DISPLAY" >/dev/null 2>&1; then
            exit 0
        fi
        sleep 0.5
    done
    exit 1
fi

exec fcitx5 -d
