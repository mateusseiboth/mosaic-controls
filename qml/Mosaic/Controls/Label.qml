import QtQuick

// Text in one of the phone text styles.
//   normal | subtle | accent | title (small caps app title) | mediumLarge |
//   large | extraLarge | huge (light pivot-header size)
Text {
    property string textStyle: "normal"

    color: textStyle === "subtle" || textStyle === "title" ? Theme.subtle
         : textStyle === "accent" ? Theme.accent
         : Theme.foreground
    font.family: Theme.fontFamily
    font.pixelSize: ({
        normal: Theme.fontNormal, subtle: Theme.fontSmall, accent: Theme.fontNormal,
        title: Theme.fontAppTitle, mediumLarge: Theme.fontMediumLarge,
        large: Theme.fontLarge, extraLarge: Theme.fontExtraLarge, huge: Theme.fontPivotHeader
    })[textStyle] || Theme.fontNormal
    font.weight: textStyle === "title" ? Font.DemiBold
               : textStyle === "huge" || textStyle === "extraLarge" ? Font.Light
               : Font.Normal
    font.capitalization: textStyle === "title" ? Font.AllUppercase : Font.MixedCase
    wrapMode: Text.Wrap
}
