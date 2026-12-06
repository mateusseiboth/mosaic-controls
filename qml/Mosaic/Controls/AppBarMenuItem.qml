import QtQml

// A text entry in the AppBar's expanded menu.
QtObject {
    property string text
    property bool enabled: true
    signal triggered()
}
