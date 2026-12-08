import QtQuick

// Radio button. Buttons sharing the same `group` (any object, e.g. a
// QtObject with `property int value`) are exclusive: checking one sets
// group.value = this.value.
Tilt {
    id: rb

    property string text
    property var group: null

    Accessible.role: Accessible.RadioButton
    Accessible.name: text
    Accessible.checkable: true
    Accessible.checked: checked
    property int value: 0
    property bool checked: group ? group.value === value : false

    implicitWidth: ring.width + 14 + label.implicitWidth
    implicitHeight: 44
    opacity: enabled ? 1 : 0.4
    tiltEnabled: enabled
    onClicked: {
        if (!enabled) return
        if (group) group.value = value
        else checked = true
    }

    Rectangle {
        id: ring
        width: 29; height: 29; radius: 14.5
        anchors.verticalCenter: parent.verticalCenter
        color: rb.pressed ? Theme.accent : "transparent"
        border.color: Theme.foreground
        border.width: 2.7
        Rectangle {
            anchors.centerIn: parent
            width: 13; height: 13; radius: 6.5
            color: Theme.foreground
            visible: rb.checked
        }
    }
    Label {
        id: label
        anchors.left: ring.right
        anchors.leftMargin: 14
        anchors.verticalCenter: parent.verticalCenter
        text: rb.text
        wrapMode: Text.NoWrap
    }
}
