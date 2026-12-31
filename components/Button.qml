import QtQuick
import qs.core

// Clickable surface with the shared hover and press feedback.
// Children go into a centered row; the button sizes itself around them.
Rectangle {
    id: root

    property int padding: Tokens.spacingSm
    default property alias content: row.data

    readonly property bool hovered: mouse.containsMouse
    readonly property bool pressed: mouse.pressed

    // button is one of Qt.LeftButton, Qt.RightButton, Qt.MiddleButton
    signal clicked(int button)
    // delta is the vertical wheel angle: positive scrolls up
    signal scrolled(int delta)

    implicitWidth: row.implicitWidth + padding * 2
    implicitHeight: Tokens.barItemHeight
    radius: Tokens.radiusFull
    color: pressed ? Theme.surfaceContainerHigh : (hovered ? Theme.surfaceContainer : "transparent")
    scale: pressed ? Tokens.pressScale : 1

    Behavior on color {
        ColorAnimation {
            duration: Anims.durShort
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Anims.standard
        }
    }

    Behavior on scale {
        NumberAnimation {
            duration: Anims.durShort
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Anims.standard
        }
    }

    Row {
        id: row

        anchors.centerIn: parent
        spacing: Tokens.spacingXs
    }

    MouseArea {
        id: mouse

        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: event => root.clicked(event.button)
        onWheel: event => root.scrolled(event.angleDelta.y)
    }
}
