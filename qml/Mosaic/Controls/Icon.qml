import QtQuick

// A glyph from the bundled icon set (white, Fluent UI System Icons, MIT).
Image {
    property string name
    property real size: 22

    width: size
    height: size
    source: name ? Theme.iconSource(name) : ""
    sourceSize: Qt.size(size * 3, size * 3)
    fillMode: Image.PreserveAspectFit
    smooth: true
}
