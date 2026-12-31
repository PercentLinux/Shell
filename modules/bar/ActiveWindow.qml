import QtQuick
import qs.core
import qs.components
import qs.services

// Title of the focused window, faded out when nothing is focused.
Label {
    text: Hypr.activeTitle
    color: Theme.surfaceTextVariant
    elide: Text.ElideRight
    opacity: text !== "" ? 1 : 0

    Behavior on opacity {
        NumberAnimation {
            duration: Anims.durMedium
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Anims.standard
        }
    }
}
