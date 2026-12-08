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

    readonly property string configUrl: StandardPaths.writableLocation(StandardPaths.ConfigLocation) + "/mosaic/theme.ini"
    // Configurações > Facilidade de acesso > tamanho do texto (shell.ini, text_scale in %).
    readonly property string shellConfigUrl: StandardPaths.writableLocation(StandardPaths.ConfigLocation) + "/mosaic/shell.ini"

    property Settings store: Settings {
        location: theme.configUrl
        category: "theme"
        property string accent: "#0050ef"
        property string background: "dark"
    }

    // The accent every app shows. Re-read from the file every couple of
    // seconds so a change made in Configurações reaches running apps.
    // (Reading a file:// URL needs QML_XHR_ALLOW_FILE_READ=1; Mosaic apps set it.)
    property string _accent: store.accent
    readonly property color accent: _accent

    function setAccent(c) {
        store.accent = c
        store.sync()
        _accent = c
    }

    // Fundo claro ou escuro (Configurações > Personalização > Cores grava
    // background=light|dark no mesmo arquivo), relido junto com o acento.
    property bool _isLight: store.background === "light"
    // Alto contraste (Configurações > Facilidade de acesso): pure black and
    // white with white borders; it wins over the light theme.
    property bool highContrast: false
    readonly property bool light: _isLight && !highContrast

    function setBackground(name) {
        store.background = name
        store.sync()
        _isLight = name === "light"
    }

    function reload() {
        readTextScale()
        const x = new XMLHttpRequest()
        try {
            x.open("GET", configUrl, false)
            x.send()
        } catch (e) {
            return
        }
        applyThemeText(x.responseText || "")
    }

    // Applies theme.ini's text (accent, background, high_contrast).
    function applyThemeText(text) {
        const m = /accent=(#[0-9a-fA-F]{6})/.exec(text)
        if (m && m[1] !== _accent) _accent = m[1]
        const b = /background=(light|dark)/.exec(text)
        const nextLight = b ? b[1] === "light" : false
        if (nextLight !== _isLight) _isLight = nextLight
        const nextContrast = /high_contrast=true/.test(text)
        if (nextContrast !== highContrast) highContrast = nextContrast
    }

    // Body text grows with the setting (100 to 200%); headers and the big
    // clock keep their size, as on the phone.
    property real textScale: 1.0
    function readTextScale() {
        const x = new XMLHttpRequest()
        try {
            x.open("GET", shellConfigUrl, false)
            x.send()
        } catch (e) {
            return
        }
        const m = /text_scale=(\d+)/.exec(x.responseText || "")
        const next = m ? Math.max(100, Math.min(200, parseInt(m[1]))) / 100 : 1.0
        if (next !== textScale) textScale = next
    }

    property Timer poll: Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: theme.reload()
    }

    // ---- Theme brushes: the phone's light and dark themes (PhoneBackground,
    // PhoneForeground, PhoneSubtle... brushes of Windows Phone 8).
    readonly property color background: light ? "#ffffff" : "#000000"
    readonly property color foreground: light ? "#de000000" : "#ffffff"
    readonly property color subtle: highContrast ? "#ffffff" : light ? "#66000000" : "#99ffffff"
    readonly property color disabled: highContrast ? "#a6a6a6" : light ? "#4d000000" : "#66ffffff"
    readonly property color chrome: highContrast ? "#000000" : light ? "#dddddd" : "#1f1f1f"
    readonly property color chromeLight: highContrast ? "#000000" : light ? "#cccccc" : "#333333"
    readonly property color border: highContrast ? "#ffffff" : light ? "#99000000" : "#bfbfbf"
    readonly property color textBox: light ? "#26000000" : "#bfbfbf"
    readonly property color textBoxFocused: "#ffffff"
    readonly property color textBoxText: "#000000"
    readonly property color error: light ? "#c50f1f" : "#ff6b6b"

    // ---- Type. Selawik (bundled, OFL) has Segoe UI's metrics: light, regular,
    // semibold and bold all register as the family "Selawik".
    readonly property string fontFamily: "Selawik"
    property FontLoader _light: FontLoader { source: Qt.resolvedUrl("fonts/selawkl.ttf") }
    property FontLoader _regular: FontLoader { source: Qt.resolvedUrl("fonts/selawk.ttf") }
    property FontLoader _semibold: FontLoader { source: Qt.resolvedUrl("fonts/selawksb.ttf") }
    property FontLoader _bold: FontLoader { source: Qt.resolvedUrl("fonts/selawkb.ttf") }

    readonly property real fontSmall: 16.8 * textScale        // PhoneFontSizeSmall 18.667
    readonly property real fontNormal: 18 * textScale         // 20
    readonly property real fontMedium: 20.4 * textScale       // 22.667
    readonly property real fontMediumLarge: 22.8 * textScale  // 25.333
    readonly property real fontLarge: 28.8 * textScale        // 32
    readonly property real fontExtraLarge: 38.4   // 42.667
    readonly property real fontExtraExtraLarge: 64.8 // 72
    readonly property real fontPivotHeader: 57.6  // pivot/panorama item headers, 64
    readonly property real fontAppTitle: 13.5     // "MESSAGING" small caps title
    readonly property real fontHuge: 96           // lock screen clock

    // ---- Spacing
    readonly property real margin: 10.8           // PhoneHorizontalMargin 12
    readonly property real pageMargin: 21.6       // content left edge, 24
    readonly property real touchTarget: 43        // minimum hit size

    // ---- On-screen keyboard: width / height. The shell widens it while an
    // app is shown sideways, so the keys get wide and short as on the phone.
    property real keyboardAspect: 3250 / 2310

    // ---- Motion
    readonly property int durationFast: 120
    readonly property int durationNormal: 250
    readonly property int durationTurnstile: 300

    // Text colour that reads on `color`: white on dark, the light theme's
    // near-black on light (perceived brightness, alpha ignored: a translucent
    // bar sits on whatever is behind it).
    function contrastOn(color) {
        const c = Qt.color(color)
        const brightness = 0.299 * c.r + 0.587 * c.g + 0.114 * c.b
        return brightness > 0.6 ? Qt.color("#de000000") : Qt.color("#ffffff")
    }

    function iconSource(name) {
        return Qt.resolvedUrl("icons/" + name + ".svg")
    }

    // "#rrggbb" plus the alpha as an SVG attribute: the SVG renderer does
    // not read Qt's "#aarrggbb".
    function _svgFill(color) {
        const c = Qt.color(color)
        const hex = n => ("0" + Math.round(n * 255).toString(16)).slice(-2)
        const rgb = "#" + hex(c.r) + hex(c.g) + hex(c.b)
        return c.a < 1 ? rgb + "\" fill-opacity=\"" + c.a.toFixed(3) : rgb
    }

    // Icons in another colour: the SVG with its white fill replaced, as a
    // data URL. Cached per name+colour.
    property var _tintCache: ({})
    function tintedIcon(name, color) {
        const hex = _svgFill(color)
        if (hex === "#ffffff") return iconSource(name)
        const key = name + hex
        if (_tintCache[key]) return _tintCache[key]
        const x = new XMLHttpRequest()
        try {
            x.open("GET", iconSource(name), false)
            x.send()
        } catch (e) {
            return iconSource(name)
        }
        const svg = (x.responseText || "").replace(/#ffffff/g, hex)
        if (!svg) return iconSource(name)
        const url = "data:image/svg+xml;utf8," + encodeURIComponent(svg)
        _tintCache[key] = url
        return url
    }
}
