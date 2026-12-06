pragma Singleton
import QtQuick
import QtCore

// Shared look: colours, type ramp and spacing.
//
// Metrics follow the Windows Phone 8 design guidelines (480 px wide view),
// scaled by 0.9 to the 432 px logical width of a 1080 px phone at 2.5x.
QtObject {
    id: theme

    // ---- Accent: one of the 20 classic phone colours, shared by every app
    // through ~/.config/mosaic/theme.ini.
    readonly property var accents: [
        { name: "lima",       color: "#a4c400" }, { name: "verde",     color: "#60a917" },
        { name: "esmeralda",  color: "#008a00" }, { name: "azul-petróleo", color: "#00aba9" },
        { name: "ciano",      color: "#1ba1e2" }, { name: "cobalto",   color: "#0050ef" },
        { name: "índigo",     color: "#6a00ff" }, { name: "violeta",   color: "#aa00ff" },
        { name: "rosa",       color: "#f472d0" }, { name: "magenta",   color: "#d80073" },
        { name: "carmesim",   color: "#a20025" }, { name: "vermelho",  color: "#e51400" },
        { name: "laranja",    color: "#fa6800" }, { name: "âmbar",     color: "#f0a30a" },
        { name: "amarelo",    color: "#e3c800" }, { name: "marrom",    color: "#825a2c" },
        { name: "oliva",      color: "#6d8764" }, { name: "aço",       color: "#647687" },
        { name: "malva",      color: "#76608a" }, { name: "taupe",     color: "#87794e" }
    ]

    property Settings store: Settings {
        location: StandardPaths.writableLocation(StandardPaths.ConfigLocation) + "/mosaic/theme.ini"
        category: "theme"
        property string accent: "#0050ef"
    }

    readonly property color accent: store.accent

    // ---- Dark theme brushes
    readonly property color background: "#000000"
    readonly property color foreground: "#ffffff"
    readonly property color subtle: "#99ffffff"
    readonly property color disabled: "#66ffffff"
    readonly property color chrome: "#1f1f1f"
    readonly property color chromeLight: "#333333"
    readonly property color border: "#bfbfbf"
    readonly property color textBox: "#bfbfbf"
    readonly property color textBoxFocused: "#ffffff"
    readonly property color textBoxText: "#000000"
    readonly property color error: "#ff6b6b"

    // ---- Type. Selawik has Segoe UI's metrics (OFL); falls back to the system sans.
    readonly property string fontFamily: "Selawik"

    readonly property real fontSmall: 16.8        // PhoneFontSizeSmall 18.667
    readonly property real fontNormal: 18         // 20
    readonly property real fontMedium: 20.4       // 22.667
    readonly property real fontMediumLarge: 22.8  // 25.333
    readonly property real fontLarge: 28.8        // 32
    readonly property real fontExtraLarge: 38.4   // 42.667
    readonly property real fontExtraExtraLarge: 64.8 // 72
    readonly property real fontPivotHeader: 57.6  // pivot/panorama item headers, 64
    readonly property real fontAppTitle: 13.5     // "MESSAGING" small caps title
    readonly property real fontHuge: 96           // lock screen clock

    // ---- Spacing
    readonly property real margin: 10.8           // PhoneHorizontalMargin 12
    readonly property real pageMargin: 21.6       // content left edge, 24
    readonly property real touchTarget: 43        // minimum hit size

    // ---- Motion
    readonly property int durationFast: 120
    readonly property int durationNormal: 250
    readonly property int durationTurnstile: 300

    function iconSource(name) {
        return Qt.resolvedUrl("icons/" + name + ".svg")
    }
}
