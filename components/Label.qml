import QtQuick
import qs.core

// Body text in the shell's text font and colors.
Text {
    color: Theme.surfaceText
    font.family: Tokens.fontText
    font.pixelSize: Tokens.fontBody
    verticalAlignment: Text.AlignVCenter

    Behavior on color {
        ColorAnimation {
            duration: Anims.durShort
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Anims.standard
        }
    }
}
