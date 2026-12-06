import QtQuick

// Thin progress bar. `indeterminate: true` shows the running dots.
Item {
    id: bar

    property real value: 0      // 0..1
    property bool indeterminate: false

    implicitWidth: 300
    implicitHeight: 6
    clip: !indeterminate

    Rectangle {
        anchors.fill: parent
        color: Theme.chromeLight
        visible: !bar.indeterminate
    }
    Rectangle {
        width: Math.max(0, Math.min(1, bar.value)) * parent.width
        height: parent.height
        color: Theme.accent
        visible: !bar.indeterminate
    }

    Repeater {
        model: bar.indeterminate ? 5 : 0
        Rectangle {
            id: dot
            required property int index
            width: 4; height: 4
            anchors.verticalCenter: parent.verticalCenter
            color: Theme.accent
            x: -10
            SequentialAnimation on x {
                running: bar.indeterminate && bar.visible
                loops: Animation.Infinite
                PauseAnimation { duration: dot.index * 120 }
                NumberAnimation { from: -10; to: bar.width * 0.4; duration: 500; easing.type: Easing.OutQuad }
                NumberAnimation { to: bar.width * 0.6; duration: 700 }
                NumberAnimation { to: bar.width + 10; duration: 500; easing.type: Easing.InQuad }
                PauseAnimation { duration: (4 - dot.index) * 120 + 300 }
            }
        }
    }
}
