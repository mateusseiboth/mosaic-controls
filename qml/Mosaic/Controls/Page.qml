import QtQuick

// A full-screen page. PageStack drives `turnAngle` for the turnstile
// transition (the page swings around its left edge).
Item {
    id: page

    property real turnAngle: 0
    // Set by PageStack so pages can navigate: `page.stack.push(...)`.
    property var stack: null

    transform: Rotation {
        origin.x: 0
        origin.y: page.height / 2
        axis { x: 0; y: 1; z: 0 }
        angle: page.turnAngle
    }
}
