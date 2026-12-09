pragma Singleton
import qs.modules.common
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

/**
 * Keep the session awake through Wayland and logind idle inhibition.
 */
Singleton {
    id: root

    property alias inhibit: idleInhibitor.enabled
    inhibit: false

    function load() {} // Force singleton initialization independently of panels.

    function restoreState() {
        if (!Persistent.ready) return;
        if (!Persistent.isNewHyprlandInstance) {
            root.inhibit = Persistent.states.idle.inhibit;
        } else {
            Persistent.states.idle.inhibit = root.inhibit;
        }
    }
    Component.onCompleted: restoreState()
    Connections {
        target: Persistent
        function onReadyChanged() { root.restoreState(); }
    }

    function toggleInhibit(active = null) {
        if (active !== null) {
            root.inhibit = active;
        } else {
            root.inhibit = !root.inhibit;
        }
        Persistent.states.idle.inhibit = root.inhibit;
    }

    // Hypridle also observes logind's idle inhibitors. This remains effective
    // when the compositor does not count the transparent Wayland surface.
    // cat exits when Quickshell closes its input, avoiding an orphaned inhibitor.
    Process {
        id: systemIdleInhibitor
        command: ["systemd-inhibit", "--what=idle", "--mode=block",
            "--who=Quickshell Keep awake", "--why=Keep system awake", "cat"]
        stdinEnabled: true
        running: root.inhibit
    }

    IpcHandler {
        target: "idleInhibitor"
        function setEnabled(enabled: bool): void { root.toggleInhibit(enabled); }
        function status(): bool { return root.inhibit; }
    }

    IdleInhibitor {
        id: idleInhibitor
        window: PanelWindow {
            // Inhibitor requires a "visible" surface
            // Actually not lol
            implicitWidth: 0
            implicitHeight: 0
            color: "transparent"
            // Just in case...
            anchors {
                right: true
                bottom: true
            }
            // Make it not interactable
            mask: Region {
                item: null
            }
        }
    }
}
