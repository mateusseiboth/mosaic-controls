import QtQuick

// Rectangular outlined button. Pressed: foreground fill, background text.
// `accent: true` gives the filled accent style used for primary actions
// (e.g. "chamar" on the dialer). Over the accent colour (alarm banner),
// set `foreground: "#ffffff"` and `pressedText: Theme.accent`.
Tilt {
    id: btn

    property string text
    Accessible.name: text
    property bool accent: false
    // Outline and text; the fill while pressed.
    property color foreground: Theme.foreground
    property color pressedText: Theme.background

    implicitWidth: Math.max(label.implicitWidth + 40, 100)
    implicitHeight: 52
    tiltEnabled: enabled
    opacity: enabled ? 1 : 0.4

    Rectangle {
        anchors.fill: parent
        color: btn.pressed ? btn.foreground : (btn.accent ? Theme.accent : "transparent")
        border.color: btn.accent && !btn.pressed ? Theme.accent : btn.foreground
        border.width: 2.7
    }
    Text {
        id: label
        anchors.centerIn: parent
        text: btn.text
        // Text on the accent fill stays white in both themes.
        color: btn.pressed ? btn.pressedText : (btn.accent ? "#ffffff" : btn.foreground)
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontNormal
        font.weight: Font.DemiBold
    }
}
