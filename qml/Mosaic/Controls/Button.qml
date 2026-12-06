import QtQuick

// Rectangular outlined button. Pressed: white fill, dark text.
// `accent: true` gives the filled accent style used for primary actions
// (e.g. "chamar" on the dialer).
Tilt {
    id: btn

    property string text
    property bool accent: false
    property bool enabled: true

    implicitWidth: Math.max(label.implicitWidth + 40, 100)
    implicitHeight: 52
    tiltEnabled: enabled
    opacity: enabled ? 1 : 0.4

    Rectangle {
        anchors.fill: parent
        color: btn.pressed ? Theme.foreground : (btn.accent ? Theme.accent : "transparent")
        border.color: btn.accent && !btn.pressed ? Theme.accent : Theme.foreground
        border.width: 2.7
    }
    Text {
        id: label
        anchors.centerIn: parent
        text: btn.text
        color: btn.pressed ? Theme.background : Theme.foreground
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontNormal
        font.weight: Font.DemiBold
    }
}
