import QtQuick

// Campo de formulário que abre um seletor (data, hora, lista): cabeçalho
// pequeno e uma caixa contornada com o valor atual, como o ListPicker fechado.
Item {
    id: field

    property string header
    property string text

    signal clicked()

    implicitWidth: 300
    implicitHeight: (header ? headerLabel.height + 4 : 0) + 48

    Label {
        id: headerLabel
        text: field.header
        textStyle: "subtle"
        visible: field.header.length > 0
    }

    Tilt {
        y: field.header ? headerLabel.height + 4 : 0
        width: parent.width
        height: 48
        onClicked: field.clicked()

        // Same box as a closed ListPicker, so pickers in a form look alike.
        Rectangle {
            anchors.fill: parent
            color: "transparent"
            border.color: Theme.foreground
            border.width: 2.7
            Text {
                anchors { left: parent.left; right: parent.right; margins: 12; verticalCenter: parent.verticalCenter }
                text: field.text
                elide: Text.ElideRight
                color: Theme.foreground
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontMedium
            }
        }
    }
}
