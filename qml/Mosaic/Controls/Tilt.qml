import QtQuick

// The phone "tilt" press effect: the item leans away from the finger, more
// the further from its centre you press, and sinks a little at the centre.
// Wrap anything tappable in it.
Item {
    id: root

    // Not "content": a derived control (Button, ListItem…) used as a delegate
    // would see this property instead of an outer item with id "content".
    default property alias tiltContent: holder.data
    property bool tiltEnabled: true
    property real maxAngle: 9

    readonly property bool pressed: area.pressed
    signal clicked()
    signal pressAndHold()

    // Screen readers (Narrador) see a button; derived controls give it a
    // name and, for check boxes and the like, a role and state.
    Accessible.role: Accessible.Button
    Accessible.focusable: true
    Accessible.onPressAction: if (enabled) root.clicked()

    // Normalised press point, -1..1 from the centre.
    property real nx: 0
    property real ny: 0

    Item { id: holder; anchors.fill: parent }

    transform: [
        Rotation {
            origin.x: root.width / 2
            origin.y: root.height / 2
            axis { x: 1; y: 0; z: 0 }
            angle: root.pressed && root.tiltEnabled ? root.ny * root.maxAngle : 0
            Behavior on angle { NumberAnimation { duration: Theme.durationFast } }
        },
        Rotation {
            origin.x: root.width / 2
            origin.y: root.height / 2
            axis { x: 0; y: 1; z: 0 }
            angle: root.pressed && root.tiltEnabled ? -root.nx * root.maxAngle : 0
            Behavior on angle { NumberAnimation { duration: Theme.durationFast } }
        },
        Scale {
            origin.x: root.width / 2
            origin.y: root.height / 2
            readonly property real depth: 1 - Math.min(1, Math.hypot(root.nx, root.ny))
            xScale: root.pressed && root.tiltEnabled ? 1 - 0.035 * depth : 1
            yScale: xScale
            Behavior on xScale { NumberAnimation { duration: Theme.durationFast } }
        }
    ]

    MouseArea {
        id: area
        anchors.fill: parent
        onPressed: (m) => {
            root.nx = Math.max(-1, Math.min(1, (m.x - width / 2) / (width / 2)))
            root.ny = Math.max(-1, Math.min(1, (m.y - height / 2) / (height / 2)))
        }
        onClicked: root.clicked()
        onPressAndHold: root.pressAndHold()
    }
}
