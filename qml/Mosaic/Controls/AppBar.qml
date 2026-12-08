import QtQuick

// The application bar along the bottom: up to four round buttons and "…".
// Tapping "…" (or swiping the bar up) slides it open to show the button
// labels and the menu items; the page behind dims.
Item {
    id: bar

    property list<AppBarButton> buttons
    property list<AppBarMenuItem> menuItems
    property bool expanded: false
    property color color: Theme.chrome
    // Glyphs, labels and "…": whatever reads on the bar's colour, so a dark
    // bar over a photo keeps white glyphs in the light theme too.
    readonly property color foreground: Theme.contrastOn(color)

    readonly property real barHeight: 64.8          // 72
    readonly property real buttonWidth: 72          // 80
    readonly property real circle: 43.2             // 48

    anchors.left: parent ? parent.left : undefined
    anchors.right: parent ? parent.right : undefined
    anchors.bottom: parent ? parent.bottom : undefined
    height: barHeight
    z: 10

    // Dim and close when tapping the page behind an open bar.
    Rectangle {
        parent: bar.parent
        anchors.fill: parent
        z: bar.z - 1
        color: "#99000000"
        visible: opacity > 0
        opacity: bar.expanded ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
        MouseArea { anchors.fill: parent; onClicked: bar.expanded = false }
    }

    Rectangle {
        id: panel
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        color: bar.color
        height: bar.barHeight + (bar.expanded ? labelsHeight + menu.height + Theme.margin : 0)
        readonly property real labelsHeight: bar.buttons.length ? 22 : 0
        Behavior on height { NumberAnimation { duration: Theme.durationNormal; easing.type: Easing.OutCubic } }
        clip: true

        // High contrast: a white line marks the bar's edge on the black page.
        Rectangle {
            width: parent.width
            height: 2
            color: Theme.border
            visible: Theme.highContrast
        }

        // Swipe the bar up to open, down to close.
        DragHandler {
            target: null
            xAxis.enabled: false
            onActiveChanged: if (!active) {
                if (translation.y < -20) bar.expanded = true
                else if (translation.y > 20) bar.expanded = false
            }
        }

        Row {
            id: buttonRow
            y: 0
            anchors.horizontalCenter: parent.horizontalCenter
            Repeater {
                model: bar.buttons
                delegate: Tilt {
                    id: b
                    required property var modelData
                    width: bar.buttonWidth
                    height: bar.barHeight + (bar.expanded ? panel.labelsHeight : 0)
                    opacity: modelData.enabled ? 1 : 0.4
                    tiltEnabled: modelData.enabled
                    enabled: modelData.enabled
                    Accessible.name: modelData.text
                    onClicked: if (modelData.enabled) { bar.expanded = false; modelData.clicked() }

                    Rectangle {
                        id: ring
                        width: bar.circle; height: bar.circle; radius: bar.circle / 2
                        x: (b.width - width) / 2
                        y: (bar.barHeight - height) / 2
                        color: b.pressed ? bar.foreground : "transparent"
                        border.color: bar.foreground
                        border.width: 2
                        Icon {
                            anchors.centerIn: parent
                            name: b.modelData.icon
                            size: 21
                            // Pressed: the glyph turns to read on the filled disc.
                            color: b.pressed ? Theme.contrastOn(bar.foreground) : bar.foreground
                        }
                    }
                    Text {
                        anchors.horizontalCenter: ring.horizontalCenter
                        anchors.top: ring.bottom
                        anchors.topMargin: 6
                        width: b.width - 4
                        horizontalAlignment: Text.AlignHCenter
                        elide: Text.ElideRight
                        text: b.modelData.text.toLowerCase()
                        color: bar.foreground
                        font.family: Theme.fontFamily
                        font.pixelSize: 12
                        opacity: bar.expanded ? 1 : 0
                        Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
                    }
                }
            }
        }

        // "…" in the top-right corner.
        Item {
            width: 48
            height: 26
            anchors.right: parent.right
            anchors.top: parent.top
            Row {
                anchors.centerIn: parent
                anchors.verticalCenterOffset: -3
                spacing: 3.5
                Repeater {
                    model: 3
                    Rectangle { width: 3.5; height: 3.5; radius: 1.75; color: bar.foreground }
                }
            }
            MouseArea { anchors.fill: parent; anchors.margins: -8; onClicked: bar.expanded = !bar.expanded }
            Accessible.role: Accessible.Button
            Accessible.name: bar.expanded ? "menos" : "mais"
            Accessible.onPressAction: bar.expanded = !bar.expanded
        }

        Column {
            id: menu
            anchors.top: buttonRow.bottom
            anchors.topMargin: Theme.margin
            x: Theme.pageMargin
            width: parent.width - Theme.pageMargin * 2
            Repeater {
                model: bar.menuItems
                delegate: Tilt {
                    id: m
                    required property var modelData
                    width: menu.width
                    height: 46
                    opacity: modelData.enabled ? 1 : 0.4
                    Accessible.role: Accessible.MenuItem
                    Accessible.name: modelData.text
                    onClicked: if (modelData.enabled) { bar.expanded = false; modelData.triggered() }
                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: m.modelData.text.toLowerCase()
                        color: bar.foreground
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontMediumLarge
                    }
                }
            }
        }
    }
}
