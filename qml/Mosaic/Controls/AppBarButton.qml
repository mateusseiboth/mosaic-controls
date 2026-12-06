import QtQml

// A round button in the AppBar: `icon` from the bundled set, `text` shown
// (lower-case) under it when the bar is expanded.
QtObject {
    property string icon
    property string text
    property bool enabled: true
    signal clicked()
}
