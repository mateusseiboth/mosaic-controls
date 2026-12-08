import QtQuick

Tilt {
    id: cb

    property string text
    property bool checked: false

    Accessible.role: Accessible.CheckBox
    Accessible.name: text
    Accessible.checkable: true
    Accessible.checked: checked

    implicitWidth: box.width + 14 + label.implicitWidth
    implicitHeight: 44
    opacity: enabled ? 1 : 0.4
    tiltEnabled: enabled
    onClicked: if (enabled) checked = !checked

    Rectangle {
        id: box
        width: 29; height: 29
        anchors.verticalCenter: parent.verticalCenter
        color: cb.pressed ? Theme.accent : "transparent"
        border.color: Theme.foreground
        border.width: 2.7
        Icon {
            anchors.centerIn: parent
            name: "checkmark"
            size: 22
            visible: cb.checked
        }
    }
    Label {
        id: label
        anchors.left: box.right
        anchors.leftMargin: 14
        anchors.verticalCenter: parent.verticalCenter
        text: cb.text
        textStyle: "normal"
        wrapMode: Text.NoWrap
    }
}
