import QtQuick

// Two-line list entry: title in the large list size, a subtle (or accent)
// second line, optional square icon on the left and widget on the right.
Tilt {
    id: item

    property string title
    property string subtitle

    Accessible.role: Accessible.ListItem
    Accessible.name: title
    Accessible.description: subtitle
    property bool subtitleAccent: false
    property string icon            // bundled glyph name, drawn on an accent square
    property alias trailing: trailingHolder.data

    implicitWidth: 400
    implicitHeight: Math.max(column.implicitHeight, iconBox.visible ? iconBox.height : 0) + 14

    Rectangle {
        id: iconBox
        visible: item.icon.length > 0
        width: 48; height: 48
        anchors.verticalCenter: parent.verticalCenter
        color: Theme.accent
        Icon { anchors.centerIn: parent; name: item.icon; size: 26; color: "#ffffff" }
    }

    Column {
        id: column
        anchors.left: iconBox.visible ? iconBox.right : parent.left
        anchors.leftMargin: iconBox.visible ? 14 : 0
        anchors.right: trailingHolder.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: -2
        Text {
            width: parent.width
            text: item.title
            elide: Text.ElideRight
            color: Theme.foreground
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontMediumLarge
        }
        Text {
            width: parent.width
            visible: item.subtitle.length > 0
            text: item.subtitle
            elide: Text.ElideRight
            color: item.subtitleAccent ? Theme.accent : Theme.subtle
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSmall
        }
    }

    Item {
        id: trailingHolder
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: childrenRect.width
        height: childrenRect.height
    }
}
