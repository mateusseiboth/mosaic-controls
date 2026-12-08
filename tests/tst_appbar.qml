import QtQuick
import QtTest
import Mosaic.Controls

// Glyphs and labels on the app bar must read on whatever colour the bar has:
// a photo viewer keeps a dark bar even in the light theme.
TestCase {
    name: "AppBar"
    width: 432; height: 200
    when: windowShown

    AppBar { id: bar }

    function test_contrast_picks_white_on_dark_colours() {
        compare(Theme.contrastOn("#000000"), Qt.color("#ffffff"))
        compare(Theme.contrastOn("#cc000000"), Qt.color("#ffffff"))
        compare(Theme.contrastOn("#1f1f1f"), Qt.color("#ffffff"))
        compare(Theme.contrastOn("#0050ef"), Qt.color("#ffffff"))
    }

    function test_contrast_picks_dark_on_light_colours() {
        compare(Theme.contrastOn("#ffffff"), Qt.color("#de000000"))
        compare(Theme.contrastOn("#dddddd"), Qt.color("#de000000"))
        compare(Theme.contrastOn("#ccdddddd"), Qt.color("#de000000"))
    }

    function test_bar_foreground_follows_its_colour() {
        bar.color = "#cc000000"
        compare(bar.foreground, Qt.color("#ffffff"))
        bar.color = "#dddddd"
        compare(bar.foreground, Qt.color("#de000000"))
    }
}
