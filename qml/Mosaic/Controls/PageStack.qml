import QtQuick
import QtQuick.Controls.Basic as C

// Page navigation with turnstile transitions. Back (the shell's back
// button arrives as Qt.Key_Back; Escape on a desktop) pops a page and
// quits the app from its first page, like on the phone.
C.StackView {
    id: stack

    focus: true
    Keys.onBackPressed: (e) => { back(); e.accepted = true }
    Keys.onEscapePressed: (e) => { back(); e.accepted = true }

    function back() {
        if (depth > 1) pop()
        else Qt.quit()
    }

    onCurrentItemChanged: if (currentItem && currentItem.stack !== undefined) currentItem.stack = stack

    readonly property int duration: Theme.durationTurnstile

    pushEnter: Transition {
        NumberAnimation { property: "turnAngle"; from: -80; to: 0; duration: stack.duration; easing.type: Easing.OutCubic }
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: stack.duration / 2 }
    }
    pushExit: Transition {
        NumberAnimation { property: "turnAngle"; from: 0; to: 80; duration: stack.duration * 0.7; easing.type: Easing.InCubic }
        NumberAnimation { property: "opacity"; from: 1; to: 0; duration: stack.duration * 0.7 }
    }
    popEnter: Transition {
        NumberAnimation { property: "turnAngle"; from: 80; to: 0; duration: stack.duration; easing.type: Easing.OutCubic }
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: stack.duration / 2 }
    }
    popExit: Transition {
        NumberAnimation { property: "turnAngle"; from: 0; to: -80; duration: stack.duration * 0.7; easing.type: Easing.InCubic }
        NumberAnimation { property: "opacity"; from: 1; to: 0; duration: stack.duration * 0.7 }
    }
    replaceEnter: pushEnter
    replaceExit: pushExit
}
