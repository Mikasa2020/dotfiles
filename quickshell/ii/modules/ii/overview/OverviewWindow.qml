pragma ComponentBehavior: Bound
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import Qt5Compat.GraphicalEffects
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

Item { // Window
    id: root
    property var toplevel
    property var windowData
    property var monitorData
    property var scale
    property bool restrictToWorkspace: true
    property real widthRatio: {
        const widgetWidth = widgetMonitor.transform & 1 ? widgetMonitor.height : widgetMonitor.width;
        const monitorWidth = monitorData.transform & 1 ? monitorData.height : monitorData.width;
        return (widgetWidth * monitorData.scale) / (monitorWidth * widgetMonitor.scale);
    }
    property real heightRatio: {
        const widgetHeight = widgetMonitor.transform & 1 ? widgetMonitor.width : widgetMonitor.height;
        const monitorHeight = monitorData.transform & 1 ? monitorData.width : monitorData.height;
        return (widgetHeight * monitorData.scale) / (monitorHeight * widgetMonitor.scale);
    }
    property real initX: {
        return Math.max((windowData?.at[0] - (monitorData?.x ?? 0) - monitorData?.reserved[0]) * widthRatio * root.scale, 0) + xOffset;
    }

    property real initY: {
        return Math.max((windowData?.at[1] - (monitorData?.y ?? 0) - monitorData?.reserved[1]) * heightRatio * root.scale, 0) + yOffset;
    }
    property real xOffset: 0
    property real yOffset: 0
    property var widgetMonitor

    property var targetWindowWidth: windowData?.size[0] * scale * widthRatio
    property var targetWindowHeight: windowData?.size[1] * scale * heightRatio
    property bool hovered: false
    property bool pressed: false

    property bool centerIcons: Config.options.overview.centerIcons
    property real iconGapRatio: 0.06
    property real iconToWindowRatio: centerIcons ? 0.35 : 0.15
    property real xwaylandIndicatorToIconRatio: 0.35
    property real iconToWindowRatioCompact: 0.6
    property string iconPath: windowData?.class?.toLowerCase() === "kitty"
        ? "file:///usr/share/icons/hicolor/256x256/apps/kitty.png"
        : Quickshell.iconPath(AppSearch.guessIcon(windowData?.class), "image-missing")
    property bool compactMode: Appearance.font.pixelSize.smaller * 4 > targetWindowHeight || Appearance.font.pixelSize.smaller * 4 > targetWindowWidth

    property bool indicateXWayland: windowData?.xwayland ?? false
    property int previewWorkspaceId: windowData?.workspace?.id ?? -1
    property bool previewCaptureActive: true
    property bool previewInitialized: false

    Component.onCompleted: previewInitialized = true

    function refreshPreview() {
        if (GlobalStates.overviewOpen) previewRefreshTimer.restart()
    }

    onPreviewWorkspaceIdChanged: {
        // A toplevel screencopy stream can go blank after Hyprland moves the window.
        // Recreate it once the move has settled, as reopening overview would do.
        if (previewInitialized && previewWorkspaceId > 0) refreshPreview()
    }

    Timer {
        id: previewRefreshTimer
        interval: 180
        onTriggered: {
            root.previewCaptureActive = false
            previewReactivateTimer.start()
        }
    }

    Timer {
        id: previewReactivateTimer
        interval: 16
        onTriggered: root.previewCaptureActive = true
    }

    x: initX
    y: initY
    width: targetWindowWidth
    height: targetWindowHeight

    property real topLeftRadius
    property real topRightRadius
    property real bottomLeftRadius
    property real bottomRightRadius

    layer.enabled: true
    layer.effect: OpacityMask {
        maskSource: Rectangle {
            width: root.width
            height: root.height
            topLeftRadius: root.topLeftRadius
            topRightRadius: root.topRightRadius
            bottomRightRadius: root.bottomRightRadius
            bottomLeftRadius: root.bottomLeftRadius
        }
    }

    Behavior on x {
        animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
    }
    Behavior on y {
        animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
    }
    Behavior on width {
        animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
    }
    Behavior on height {
        animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
    }

    Rectangle {
        anchors.fill: parent
        color: Appearance.colors.colSurfaceContainerLow
    }

    Loader {
        anchors.fill: parent
        active: GlobalStates.overviewOpen && root.previewCaptureActive
        sourceComponent: ScreencopyView {
            id: windowPreview
            captureSource: root.toplevel
            live: true

            // Color overlay for interactions
            Rectangle {
                anchors.fill: parent
                topLeftRadius: root.topLeftRadius
                topRightRadius: root.topRightRadius
                bottomRightRadius: root.bottomRightRadius
                bottomLeftRadius: root.bottomLeftRadius
                color: pressed ? ColorUtils.transparentize(Appearance.colors.colLayer2Active, 0.5) : 
                    hovered ? ColorUtils.transparentize(Appearance.colors.colLayer2Hover, 0.7) : 
                    ColorUtils.transparentize(Appearance.colors.colLayer2)
                border.color : ColorUtils.transparentize(Appearance.m3colors.m3outline, 0.88)
                border.width : 1
            }

            StyledImage {
                id: windowIcon
                property real baseSize: Math.min(root.targetWindowWidth, root.targetWindowHeight)
                anchors {
                    top: root.centerIcons ? undefined : parent.top
                    left: root.centerIcons ? undefined : parent.left
                    centerIn: root.centerIcons ? parent : undefined
                    margins: baseSize * root.iconGapRatio
                }
                property var iconSize: {
                    // console.log("-=-=-", root.toplevel.title, "-=-=-")
                    // console.log("Target window size:", targetWindowWidth, targetWindowHeight)
                    // console.log("Icon ratio:", root.compactMode ? root.iconToWindowRatioCompact : root.iconToWindowRatio)
                    // console.log("Scale:", root.monitorData.scale)
                    // console.log("Final:", Math.min(targetWindowWidth, targetWindowHeight) * (root.compactMode ? root.iconToWindowRatioCompact : root.iconToWindowRatio) / root.monitorData.scale)
                    return baseSize * (root.compactMode ? root.iconToWindowRatioCompact : root.iconToWindowRatio);
                }
                mipmap: true
                Layout.alignment: Qt.AlignHCenter
                source: root.iconPath
                width: iconSize
                height: iconSize

                Behavior on width {
                    animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
                }
                Behavior on height {
                    animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
                }
            }
        }
    }
}
