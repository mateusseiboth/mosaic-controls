import QtQuick

// Pivot: small-caps app title, a strip of big lower-case headers with the
// current one first, and pages that swipe sideways. It wraps around: past
// the last page comes the first, and the headers rotate along.
Item {
    id: pivot

    property string title
    // Cores do título e dos cabeçalhos: quem põe o pivot sobre a cor de
    // destaque (a faixa do Notas) passa branco.
    property color titleColor: Theme.subtle
    property color headerColor: Theme.foreground
    property color headerDimColor: Theme.disabled
    default property list<PivotItem> items
    readonly property int count: items.length
    readonly property int currentIndex: count ? mod(Math.round(offset), count) : 0

    // Continuous position: 1.0 = one page to the left. Not wrapped while moving.
    property real offset: 0

    clip: true

    function mod(a, n) { return ((a % n) + n) % n }
    // Distance of page i from the current position, wrapped to [-count/2, count/2).
    function rel(i) {
        const n = count
        return mod(i - offset + n / 2, n) - n / 2
    }
    function goTo(i) {
        const steps = mod(i - Math.round(offset), count)
        settle.to = Math.round(offset) + steps
        settle.restart()
    }

    NumberAnimation {
        id: settle
        target: pivot
        property: "offset"
        duration: Theme.durationNormal
        easing.type: Easing.OutCubic
        onFinished: pivot.offset = pivot.mod(Math.round(pivot.offset), pivot.count)
    }

    Label {
        id: titleLabel
        x: Theme.pageMargin
        y: Theme.margin
        text: pivot.title
        textStyle: "title"
        color: pivot.titleColor
        visible: pivot.title.length > 0
    }

    // ---- Header strip
    Item {
        id: strip
        anchors.top: titleLabel.visible ? titleLabel.bottom : parent.top
        anchors.topMargin: -6
        width: parent.width
        height: Theme.fontPivotHeader * 1.35

        readonly property int base: pivot.count ? pivot.mod(Math.floor(pivot.offset), pivot.count) : 0
        readonly property real frac: pivot.offset - Math.floor(pivot.offset)

        // Width of the header that is sliding out, to know how far to move.
        TextMetrics {
            id: baseWidth
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontPivotHeader
            font.weight: Font.Light
            text: pivot.items[strip.base] ? pivot.items[strip.base].header : ""
        }

        // Headers from `base` onwards; while swiping, the row slides left by
        // the fraction of the first header's width.
        Row {
            id: headerRow
            spacing: Theme.pageMargin * 0.8
            x: Theme.pageMargin - strip.frac * (baseWidth.advanceWidth + spacing)

            Repeater {
                model: pivot.count
                delegate: Text {
                    required property int index
                    readonly property int page: pivot.mod(strip.base + index, pivot.count)
                    text: pivot.items[page] ? pivot.items[page].header : ""
                    color: page === pivot.currentIndex ? pivot.headerColor : pivot.headerDimColor
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontPivotHeader
                    font.weight: Font.Light
                    Behavior on color { ColorAnimation { duration: Theme.durationFast } }
                    MouseArea { anchors.fill: parent; onClicked: pivot.goTo(parent.page) }
                }
            }
        }
    }

    // ---- Pages
    Item {
        id: pages
        anchors { top: strip.bottom; left: parent.left; right: parent.right; bottom: parent.bottom }
    }

    function adopt() {
        for (let i = 0; i < items.length; i++) {
            const item = items[i]
            const idx = i
            item.parent = pages
            item.width = Qt.binding(() => pages.width)
            item.height = Qt.binding(() => pages.height)
            item.x = Qt.binding(() => pivot.rel(idx) * pages.width)
            item.visible = Qt.binding(() => Math.abs(pivot.rel(idx)) < 1)
        }
    }
    onItemsChanged: adopt()
    Component.onCompleted: adopt()

    DragHandler {
        id: drag
        target: null
        yAxis.enabled: false
        property real start: 0
        onActiveChanged: {
            if (active) {
                settle.stop()
                start = Math.round(pivot.offset)
            } else {
                const d = pivot.offset - start
                settle.to = start + (d > 0.12 ? 1 : d < -0.12 ? -1 : 0)
                settle.restart()
            }
        }
        onTranslationChanged: if (active) pivot.offset = start - translation.x / pivot.width
    }
}
