import QtQuick

// Toggle switch: optional header above, the switch, and "Ligado"/"Desligado".
// Tap or drag the thumb.
Item {
    id: sw

    property string header
    property bool checked: false
    property string onText: "Ligado"
    property string offText: "Desligado"
    // false: a tap only emits toggled() and `checked` follows whatever it is
    // bound to (e.g. the real Wi-Fi state).
    property bool autoToggle: true
    signal toggled()

    implicitWidth: 300
    implicitHeight: (header ? headerLabel.height + 4 : 0) + 44
    opacity: enabled ? 1 : 0.4

    Label {
        id: headerLabel
        text: sw.header
        textStyle: "subtle"
        visible: sw.header.length > 0
    }

    Item {
        id: track
        y: sw.header ? headerLabel.height + 4 : 0
        width: 62
        height: 44

        // Outer frame and fill.
        Rectangle {
            id: frame
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width
            height: 22
            color: "transparent"
            border.color: Theme.foreground
            border.width: 2
            Rectangle {
                anchors.fill: parent
                anchors.margins: 4
                color: sw.checked ? Theme.accent : "transparent"
            }
        }
        // Thumb: a tall white bar that overlaps the frame.
        Rectangle {
            id: thumb
            width: 12
            height: 30
            anchors.verticalCenter: parent.verticalCenter
            x: sw.checked ? track.width - width : 0
            color: Theme.foreground
            Behavior on x { NumberAnimation { duration: Theme.durationFast; easing.type: Easing.OutCubic } }
        }
    }

    Label {
        anchors.left: track.right
        anchors.leftMargin: 16
        anchors.verticalCenter: track.verticalCenter
        text: sw.checked ? sw.onText : sw.offText
        textStyle: "mediumLarge"
    }

    MouseArea {
        anchors.fill: parent
        enabled: sw.enabled
        onClicked: {
            if (sw.autoToggle) sw.checked = !sw.checked
            sw.toggled()
        }
    }
}
