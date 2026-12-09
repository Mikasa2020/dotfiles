pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

/**
 * Provides access to some Hyprland data not available in Quickshell.Hyprland.
 */
Singleton {
    id: root
    property var windowList: []
    property var addresses: []
    property var windowByAddress: ({})
    property var workspaces: []
    property var workspaceIds: []
    property var workspaceById: ({})
    property var activeWorkspace: null
    property var monitors: []
    property var layers: ({})

    // Convenient stuff

    function toplevelsForWorkspace(workspace) {
        return ToplevelManager.toplevels.values.filter(toplevel => {
            const address = `0x${toplevel.HyprlandToplevel?.address}`;
            var win = HyprlandData.windowByAddress[address];
            return win?.workspace?.id === workspace;
        })
    }

    function hyprlandClientsForWorkspace(workspace) {
        return root.windowList.filter(win => win.workspace.id === workspace);
    }

    function clientForToplevel(toplevel) {
        if (!toplevel || !toplevel.HyprlandToplevel) {
            return null;
        }
        const address = `0x${toplevel?.HyprlandToplevel?.address}`;
        return root.windowByAddress[address];
    }

    // Internals

    // Coalesce bursts without dropping events received while a query is running.
    // Bits: clients=1, monitors=2, layers=4, workspaces=8, active workspace=16.
    property int pendingUpdates: 0

    function scheduleUpdate(mask) {
        pendingUpdates |= mask;
        if (!refreshTimer.running) refreshTimer.start();
    }

    function flushUpdates() {
        const queries = [getClients, getMonitors, getLayers, getWorkspaces, getActiveWorkspace];
        for (let i = 0; i < queries.length; ++i) {
            const bit = 1 << i;
            if ((pendingUpdates & bit) && !queries[i].running) {
                pendingUpdates &= ~bit;
                queries[i].running = true;
            }
        }
        if (pendingUpdates) refreshTimer.start();
    }

    Timer {
        id: refreshTimer
        interval: 50
        onTriggered: root.flushUpdates()
    }

    function updateWindowList() { scheduleUpdate(1); }
    function updateLayers() { scheduleUpdate(4); }
    function updateMonitors() { scheduleUpdate(2); }
    function updateWorkspaces() { scheduleUpdate(24); }
    function updateAll() { scheduleUpdate(31); }

    function handleEvent(name) {
        if (["configreloaded", "monitoradded", "monitoraddedv2", "monitorremoved", "monitorremovedv2"].includes(name)) {
            updateAll();
        } else if (["workspace", "workspacev2", "focusedmon", "focusedmonv2",
                    "createworkspace", "createworkspacev2", "destroyworkspace", "destroyworkspacev2",
                    "moveworkspace", "moveworkspacev2", "renameworkspace",
                    "activespecial", "activespecialv2"].includes(name)) {
            scheduleUpdate(27);
        } else if (["openwindow", "closewindow", "movewindow", "movewindowv2", "fullscreen"].includes(name)) {
            scheduleUpdate(27);
        } else if (["activewindow", "activewindowv2", "windowtitle", "windowtitlev2",
                    "changefloatingmode", "urgent", "minimize", "pin", "windowrule",
                    "togglegroup", "moveintogroup", "moveoutofgroup", "ignoregrouplock", "lockgroups"].includes(name)) {
            updateWindowList();
        } else if (["openlayer", "closelayer"].includes(name)) {
            updateLayers();
        }
    }

    function biggestWindowForWorkspace(workspaceId) {
        const windowsInThisWorkspace = HyprlandData.windowList.filter(w => w.workspace.id == workspaceId);
        return windowsInThisWorkspace.reduce((maxWin, win) => {
            const maxArea = (maxWin?.size?.[0] ?? 0) * (maxWin?.size?.[1] ?? 0);
            const winArea = (win?.size?.[0] ?? 0) * (win?.size?.[1] ?? 0);
            return winArea > maxArea ? win : maxWin;
        }, null);
    }

    Component.onCompleted: {
        updateAll();
    }

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            root.handleEvent(event.name);
        }
    }

    Process {
        id: getClients
        command: ["hyprctl", "clients", "-j"]
        stdout: StdioCollector {
            id: clientsCollector
            onStreamFinished: {
                root.windowList = JSON.parse(clientsCollector.text)
                let tempWinByAddress = {};
                for (var i = 0; i < root.windowList.length; ++i) {
                    var win = root.windowList[i];
                    tempWinByAddress[win.address] = win;
                }
                root.windowByAddress = tempWinByAddress;
                root.addresses = root.windowList.map(win => win.address);
            }
        }
    }

    Process {
        id: getMonitors
        command: ["hyprctl", "monitors", "-j"]
        stdout: StdioCollector {
            id: monitorsCollector
            onStreamFinished: {
                root.monitors = JSON.parse(monitorsCollector.text);
            }
        }
    }

    Process {
        id: getLayers
        command: ["hyprctl", "layers", "-j"]
        stdout: StdioCollector {
            id: layersCollector
            onStreamFinished: {
                root.layers = JSON.parse(layersCollector.text);
            }
        }
    }

    Process {
        id: getWorkspaces
        command: ["hyprctl", "workspaces", "-j"]
        stdout: StdioCollector {
            id: workspacesCollector
            onStreamFinished: {
                var rawWorkspaces = JSON.parse(workspacesCollector.text);
                // Filter out invalid workspace ids (e.g. lock-screen temp workspace 2147483647 - N)
                root.workspaces = rawWorkspaces.filter(ws => ws.id >= 1 && ws.id <= 100);
                let tempWorkspaceById = {};
                for (var i = 0; i < root.workspaces.length; ++i) {
                    var ws = root.workspaces[i];
                    tempWorkspaceById[ws.id] = ws;
                }
                root.workspaceById = tempWorkspaceById;
                root.workspaceIds = root.workspaces.map(ws => ws.id);
            }
        }
    }

    Process {
        id: getActiveWorkspace
        command: ["hyprctl", "activeworkspace", "-j"]
        stdout: StdioCollector {
            id: activeWorkspaceCollector
            onStreamFinished: {
                root.activeWorkspace = JSON.parse(activeWorkspaceCollector.text);
            }
        }
    }
}
