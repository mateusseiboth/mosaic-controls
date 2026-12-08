import QtQuick
import QtTest
import Mosaic.Controls

// What a screen reader (Narrador) hears for each control.
TestCase {
    name: "Accessible"

    Button { id: button; text: "salvar" }
    CheckBox { id: check; text: "Lembrar"; checked: true }
    ToggleSwitch { id: toggle; header: "Wi-Fi" }
    ListItem { id: item; title: "Ana"; subtitle: "celular" }

    function test_names_and_roles() {
        compare(button.Accessible.name, "salvar")
        compare(button.Accessible.role, Accessible.Button)
        compare(check.Accessible.role, Accessible.CheckBox)
        verify(check.Accessible.checked)
        compare(toggle.Accessible.name, "Wi-Fi")
        compare(item.Accessible.name, "Ana")
        compare(item.Accessible.description, "celular")
    }

    function test_the_switch_flips_like_a_tap() {
        verify(!toggle.checked)
        toggle.flip()
        verify(toggle.checked)
    }
}
