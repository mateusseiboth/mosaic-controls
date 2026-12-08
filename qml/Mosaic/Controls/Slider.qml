import QtQuick

// Horizontal slider: accent fill on a dark track, thin white thumb.
Item {
    id: slider

    property string header
    property real from: 0
    property real to: 100
    property real value: 0
    property real stepSize: 0
    // Trilho e marcador: o player de vídeo, sempre escuro, passa os seus.
    property color trackColor: Theme.chromeLight
    property color thumbColor: Theme.foreground
    signal moved()

    implicitWidth: 300
    implicitHeight: (header ? headerLabel.height + 2 : 0) + 40
    opacity: enabled ? 1 : 0.4

    readonly property real position: to > from ? (value - from) / (to - from) : 0

    Label {
        id: headerLabel
        text: slider.header
        textStyle: "subtle"
        visible: slider.header.length > 0
    }

    Item {
        id: groove
        y: slider.header ? headerLabel.height + 2 : 0
        width: parent.width
        height: 40

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width
            height: 10
            color: slider.trackColor
        }
        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: slider.position * parent.width
            height: 10
            color: Theme.accent
        }
        Rectangle {
            width: 10
            height: 28
            anchors.verticalCenter: parent.verticalCenter
            x: slider.position * (parent.width - width)
            color: slider.thumbColor
        }

        MouseArea {
            anchors.fill: parent
            anchors.margins: -10
            enabled: slider.enabled
            preventStealing: true
            function setFrom(mx) {
                let p = Math.max(0, Math.min(1, (mx - 10) / groove.width))
                let v = slider.from + p * (slider.to - slider.from)
                if (slider.stepSize > 0) v = Math.round(v / slider.stepSize) * slider.stepSize
                if (v !== slider.value) { slider.value = v; slider.moved() }
            }
            onPressed: (m) => setFrom(m.x)
            onPositionChanged: (m) => setFrom(m.x)
        }
    }
}
