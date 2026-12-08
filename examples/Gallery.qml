// Run:  qml -I qml examples/Gallery.qml
// Shots: QT_QPA_PLATFORM=offscreen qml -I qml examples/Gallery.qml -- --screenshots=<dir>
import QtQuick
import QtQuick.Window
import Mosaic.Controls

Window {
    id: win
    width: 432
    height: 960
    visible: true
    color: Theme.background
    title: "Mosaic Controls"

    // grabToImage() leaves out the window colour: paint it for the shots.
    Rectangle { anchors.fill: parent; color: Theme.background }

    PageStack {
        id: stack
        anchors.fill: parent
        anchors.topMargin: 24
        initialItem: home
    }

    Component {
        id: home
        Page {
            id: page

            Pivot {
                id: pivot
                anchors.fill: parent
                anchors.bottomMargin: 64.8
                title: "Galeria"

                PivotItem {
                    header: "botões"
                    Column {
                        x: Theme.pageMargin
                        width: parent.width - Theme.pageMargin * 2
                        spacing: Theme.margin * 1.5
                        Button { text: "botão" }
                        Button { text: "ação principal"; accent: true }
                        ToggleSwitch { header: "Wi-Fi"; checked: true }
                        ToggleSwitch { header: "Bluetooth" }
                        CheckBox { text: "Lembrar de mim"; checked: true }
                        QtObject { id: grp; property int value: 0 }
                        RadioButton { text: "Desligado"; group: grp; value: 0 }
                        RadioButton { text: "Quando a bateria estiver abaixo de 20%"; group: grp; value: 1 }
                    }
                }

                PivotItem {
                    header: "entrada"
                    Column {
                        x: Theme.pageMargin
                        width: parent.width - Theme.pageMargin * 2
                        spacing: Theme.margin * 1.5
                        Label { text: "Bateria restante"; textStyle: "subtle" }
                        Label { text: "90%"; textStyle: "extraLarge" }
                        ProgressBar { width: parent.width; value: 0.9 }
                        Slider { width: parent.width; header: "Brilho"; value: 60 }
                        TextBox { width: parent.width; header: "Nome"; placeholder: "digite seu nome" }
                        Label { text: "Carregando…"; textStyle: "subtle" }
                        ProgressBar { width: parent.width; indeterminate: true }
                        Button { text: "abrir caixa de mensagem"; onClicked: msg.show() }
                        Button { text: "outra página"; onClicked: page.stack.push(second) }
                    }
                }

                PivotItem {
                    header: "listas"
                    ListView {
                        anchors.fill: parent
                        anchors.leftMargin: Theme.pageMargin
                        anchors.rightMargin: Theme.pageMargin
                        clip: true
                        spacing: 4
                        model: [
                            ["Natália", "celular, 10:32", "call"],
                            ["+55 67 99999-0000", "perdida, ontem", "call"],
                            ["Mensagens", "3 novas", "chat"],
                            ["Música", "tocando agora", "music_note_2"],
                            ["Câmera", "", "camera"],
                            ["Configurações", "sistema, rede, aparência", "settings"],
                        ]
                        delegate: ListItem {
                            required property var modelData
                            width: ListView.view.width
                            title: modelData[0]
                            subtitle: modelData[1]
                            subtitleAccent: modelData[1].startsWith("perdida")
                            icon: modelData[2]
                        }
                    }
                }
            }

            AppBar {
                id: appBar
                buttons: [
                    AppBarButton { icon: "add"; text: "novo" },
                    AppBarButton { icon: "search"; text: "pesquisar" },
                    AppBarButton { icon: "settings"; text: "configurações" }
                ]
                menuItems: [
                    AppBarMenuItem { text: "selecionar" },
                    AppBarMenuItem { text: "sobre" }
                ]
            }

            MessageBox {
                id: msg
                title: "Excluir conversa?"
                message: "Todas as mensagens desta conversa serão excluídas."
                buttons: ["excluir", "cancelar"]
            }

            // Screenshot driver.
            Timer {
                readonly property string dir: {
                    const a = Qt.application.arguments.find(s => s.startsWith("--screenshots="))
                    return a ? a.split("=")[1] : ""
                }
                property int step: 0
                interval: 900
                repeat: true
                running: dir.length > 0
                onTriggered: {
                    const save = n => win.contentItem.grabToImage(r => r.saveToFile(dir + "/" + n + ".png"))
                    const steps = [
                        () => save("pivot-buttons"),
                        () => pivot.goTo(1),
                        () => save("pivot-input"),
                        () => pivot.goTo(2),
                        () => save("pivot-lists"),
                        () => { pivot.offset = 2.45 },
                        () => save("pivot-swipe"),
                        () => { pivot.offset = 2; appBar.expanded = true },
                        () => save("appbar-open"),
                        () => { appBar.expanded = false; msg.show() },
                        () => save("messagebox"),
                    ]
                    if (step < steps.length) steps[step]()
                    else Qt.quit()
                    step++
                }
            }
        }
    }

    Component {
        id: second
        Page {
            Label { x: Theme.pageMargin; y: Theme.margin; text: "Galeria"; textStyle: "title" }
            Label { x: Theme.pageMargin; y: 30; text: "detalhes"; textStyle: "huge" }
            Label {
                x: Theme.pageMargin; y: 120
                width: parent.width - Theme.pageMargin * 2
                text: "Esta página entrou com a transição turnstile. Volte com Esc (no telefone, o botão voltar)."
            }
        }
    }
}
