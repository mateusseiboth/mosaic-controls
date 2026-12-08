import QtQuick

// A glyph from the bundled icon set (Fluent UI System Icons, MIT). The SVGs
// are white; any other `color` is applied by rewriting the SVG's fill.
// Follows the theme's foreground; glyphs drawn on the accent colour (tiles,
// list squares, filled buttons) pass `color: "#ffffff"`.
Image {
    id: icon

    property string name
    property real size: 22
    property color color: Theme.foreground

    width: size
    height: size
    sourceSize: Qt.size(size * 3, size * 3)
    fillMode: Image.PreserveAspectFit
    smooth: true
    source: name ? Theme.tintedIcon(name, color) : ""
}
