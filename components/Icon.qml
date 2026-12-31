import QtQuick
import qs.core

// Material Symbols glyph. `name` is the ligature name, for example "wifi".
Text {
    property string name
    property int size: Tokens.iconMd

    text: name
    color: Theme.surfaceText
    font.family: Tokens.fontIcon
    font.pixelSize: size
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter

    Behavior on color {
        ColorAnimation {
            duration: Anims.durShort
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Anims.standard
        }
    }
}
