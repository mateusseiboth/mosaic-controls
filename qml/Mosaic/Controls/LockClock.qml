import QtQuick

// The lock screen clock: white over the photo or the accent, in both themes.

Column {
    id: root
    spacing: -8

    property date now: new Date()

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.now = new Date()
    }

    Text {
        text: Qt.formatTime(root.now, "HH:mm")
        color: "#ffffff"
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontHuge
        font.weight: Font.Light
    }
    Text {
        text: root.now.toLocaleDateString(Qt.locale(), "dddd, d 'de' MMMM")
        color: "#ffffff"
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontMedium
        leftPadding: 4
    }
}
