import QtQuick
import QtTest
import Mosaic.Controls

// theme.ini as Configurações writes it: accent, light or dark, high contrast.
TestCase {
    name: "Theme"

    function cleanup() {
        Theme.applyThemeText("[theme]\naccent=#0050ef\nbackground=dark\n")
    }

    function test_reads_accent_and_background() {
        Theme.applyThemeText("[theme]\naccent=#e51400\nbackground=light\n")
        compare(Theme.accent, Qt.color("#e51400"))
        verify(Theme.light)
        compare(Theme.background, Qt.color("#ffffff"))
    }

    function test_high_contrast_is_black_and_white() {
        Theme.applyThemeText("[theme]\nbackground=light\nhigh_contrast=true\n")
        verify(Theme.highContrast)
        verify(!Theme.light)
        compare(Theme.background, Qt.color("#000000"))
        compare(Theme.foreground, Qt.color("#ffffff"))
        compare(Theme.subtle, Qt.color("#ffffff"))
        compare(Theme.chrome, Qt.color("#000000"))
        compare(Theme.border, Qt.color("#ffffff"))
    }

    function test_high_contrast_off_by_default() {
        Theme.applyThemeText("[theme]\nbackground=dark\n")
        verify(!Theme.highContrast)
        compare(Theme.subtle, Qt.color("#99ffffff"))
    }
}
