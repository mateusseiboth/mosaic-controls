import QtQuick

// Text box: light grey when idle, white with an accent border when focused.
FocusScope {
    id: box

    property alias text: input.text
    property string header
    property string placeholder
    property alias echoMode: input.echoMode
    property alias inputMethodHints: input.inputMethodHints
    signal accepted()

    implicitWidth: 300
    implicitHeight: (header ? headerLabel.height + 4 : 0) + 48

    Label {
        id: headerLabel
        text: box.header
        textStyle: "subtle"
        visible: box.header.length > 0
    }

    Rectangle {
        y: box.header ? headerLabel.height + 4 : 0
        width: parent.width
        height: 48
        color: input.activeFocus ? Theme.textBoxFocused : Theme.textBox
        border.color: input.activeFocus ? Theme.accent : "transparent"
        border.width: 2.7

        TextInput {
            id: input
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            verticalAlignment: TextInput.AlignVCenter
            color: Theme.textBoxText
            selectionColor: Theme.accent
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontMedium
            clip: true
            focus: true
            onAccepted: box.accepted()
        }
        Text {
            anchors.fill: input
            verticalAlignment: Text.AlignVCenter
            text: box.placeholder
            color: "#666666"
            font: input.font
            visible: input.text.length === 0 && !input.activeFocus
        }
    }
}
