import QtQuick

// Message box docked to the top of the screen, dimming the rest.
// Up to two buttons; `closed(index)` tells which was pressed (-1 = back/outside).
Item {
    id: mb

    property string title
    property string message
    property var buttons: ["ok"]
    property bool open: false
    signal closed(int index)

    function show() { open = true }
    function close(i) { open = false; closed(i) }

    anchors.fill: parent
    z: 100
    visible: opacity > 0
    opacity: open ? 1 : 0
    Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }

    Rectangle {
        anchors.fill: parent
        color: "#99000000"
        MouseArea { anchors.fill: parent; onClicked: mb.close(-1) }
    }

    Rectangle {
        id: panel
        width: parent.width
        height: msgContent.height + Theme.pageMargin * 2
        color: Theme.chrome
        // Swings down from the top edge.
        transform: Rotation {
            origin.y: 0
            axis { x: 1; y: 0; z: 0 }
            angle: mb.open ? 0 : -60
            Behavior on angle { NumberAnimation { duration: Theme.durationNormal; easing.type: Easing.OutCubic } }
        }
        MouseArea { anchors.fill: parent }

        Column {
            id: msgContent
            x: Theme.pageMargin
            y: Theme.pageMargin
            width: parent.width - Theme.pageMargin * 2
            spacing: Theme.margin * 1.5

            Label { width: parent.width; text: mb.title; textStyle: "large"; visible: text.length > 0 }
            Label { width: parent.width; text: mb.message; visible: text.length > 0 }

            Row {
                width: parent.width
                spacing: Theme.margin
                Repeater {
                    model: mb.buttons
                    delegate: Button {
                        required property string modelData
                        required property int index
                        width: (msgContent.width - Theme.margin * (mb.buttons.length - 1)) / mb.buttons.length
                        text: modelData
                        onClicked: mb.close(index)
                    }
                }
            }
        }
    }
}
