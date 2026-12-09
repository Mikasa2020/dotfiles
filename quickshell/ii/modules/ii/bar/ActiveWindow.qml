import qs.services
import qs.modules.common
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

Item {
    id: root
    readonly property HyprlandMonitor monitor: Hyprland.monitorFor(root.QsWindow.window?.screen)
    readonly property Toplevel activeWindow: ToplevelManager.activeToplevel

    property string activeWindowAddress: `0x${activeWindow?.HyprlandToplevel?.address}`
    property bool focusingThisMonitor: HyprlandData.activeWorkspace?.monitor == monitor?.name
    property var biggestWindow: HyprlandData.biggestWindowForWorkspace(HyprlandData.monitors[root.monitor?.id]?.activeWorkspace.id)

    implicitWidth: 180
    clip: true

    RowLayout {
        id: windowInfoRow

        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 16

        BarText {

            Layout.minimumWidth: 0
            Layout.preferredHeight: 26
            wrapMode: Text.NoWrap
            maximumLineCount: 1
            textFormat: Text.PlainText
            Layout.maximumWidth: Math.max(0, windowInfoRow.width * 0.4)
            font.weight: Font.Bold
            font.variableAxes: ({ "wght": 700 })
            color: Appearance.barPalette.foreground
            elide: Text.ElideRight
            text: root.focusingThisMonitor && root.activeWindow?.activated && root.biggestWindow ? 
                root.activeWindow?.appId :
                (root.biggestWindow?.class) ?? Translation.tr("Desktop")

        }

        BarText {

            Layout.minimumWidth: 0
            Layout.fillWidth: true
            Layout.preferredHeight: 26
            wrapMode: Text.NoWrap
            maximumLineCount: 1
            textFormat: Text.PlainText
            color: Appearance.barPalette.foreground
            elide: Text.ElideRight
            text: root.focusingThisMonitor && root.activeWindow?.activated && root.biggestWindow ? 
                root.activeWindow?.title :
                (root.biggestWindow?.title) ?? `${Translation.tr("Workspace")} ${monitor?.activeWorkspace?.id ?? 1}`
        }

    }

}
