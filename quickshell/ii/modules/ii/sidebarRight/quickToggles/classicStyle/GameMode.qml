import qs.modules.common
import qs.modules.common.widgets
import qs.services
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick

QuickToggleButton {
    id: root
    buttonIcon: "gamepad"

    onClicked: {
        root.toggled = !root.toggled
        if (root.toggled) {
            Quickshell.execDetached(["hyprctl", "eval", "hl.config({ animations = { enabled = false }, decoration = { shadow = { enabled = false }, blur = { enabled = false }, rounding = 0 }, general = { gaps_in = 0, gaps_out = 0, border_size = 1, allow_tearing = true } })"])
        } else {
            Quickshell.execDetached(["hyprctl", "reload"])
        }
    }
    Process {
        id: fetchActiveState
        running: true
        command: ["hyprctl", "getoption", "-j", "animations:enabled"]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    root.toggled = JSON.parse(text).bool === false;
                } catch (error) {
                    console.warn(`[GameMode] Failed to read active state: ${error}`);
                }
            }
        }
    }
    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name === "configreloaded")
                fetchActiveState.running = true;
        }
    }
    StyledToolTip {
        text: Translation.tr("Game mode")
    }
}
