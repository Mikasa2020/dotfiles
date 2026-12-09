import QtQuick
import QtQuick.Layouts
import qs.modules.common
import qs.modules.common.widgets

StyledText {
    id: root
    // Keep the bar's line box and baseline stable when fallback fonts add
    // taller emoji or icon glyphs to the text.
    font.pixelSize: 20
    Layout.preferredHeight: 26
    height: 26
    verticalAlignment: Text.AlignTop
    topPadding: 21 - baselineProbe.baselineOffset
    bottomPadding: 0
    font.family: Appearance.font.family.main
    renderType: Text.NativeRendering
    font.hintingPreference: Font.PreferFullHinting

    Text {
        id: baselineProbe
        visible: false
        text: root.text
        font: root.font
        textFormat: root.textFormat
        renderType: root.renderType
        verticalAlignment: Text.AlignTop
    }
}
