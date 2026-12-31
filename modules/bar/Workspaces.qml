import QtQuick
import qs.core
import qs.services

// Workspace indicators for one screen: active one is a wide pill,
// occupied ones a bright dot, empty ones a dim dot.
// Click switches workspace, scrolling cycles through them.
Rectangle {
    id: root

    required property var targetScreen

    readonly property int activeId: Hypr.activeWorkspaceId(targetScreen)
    // Always show the configured number, more if higher ones exist.
    readonly property int count: Math.max(Config.barWorkspaceCount, Hypr.highestWorkspace)

    implicitWidth: row.implicitWidth + Tokens.spacingSm * 2
    implicitHeight: Tokens.barItemHeight
    radius: Tokens.radiusFull
    color: Theme.surfaceContainerLow

    Row {
        id: row

        anchors.centerIn: parent
        spacing: 0

        Repeater {
            model: root.count

            delegate: Item {
                id: ws

                required property int index

                readonly property int wsId: index + 1
                readonly property bool isActive: wsId === root.activeId
                readonly property bool isOccupied: Hypr.workspaceExists(wsId)

                width: dot.width + Tokens.spacingSm
                height: root.height

                Rectangle {
                    id: dot

                    anchors.centerIn: parent
                    width: ws.isActive ? Tokens.indicatorActiveWidth : Tokens.indicatorSize
                    height: Tokens.indicatorSize
                    radius: Tokens.radiusFull
                    color: ws.isActive ? Theme.primary : (ws.isOccupied ? Theme.surfaceTextVariant : Theme.outline)

                    Behavior on width {
                        NumberAnimation {
                            duration: Anims.durMedium
                            easing.type: Easing.BezierSpline
                            easing.bezierCurve: Anims.emphasized
                        }
                    }

                    Behavior on color {
                        ColorAnimation {
                            duration: Anims.durShort
                            easing.type: Easing.BezierSpline
                            easing.bezierCurve: Anims.standard
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Hypr.focusWorkspace(ws.wsId)
                }
            }
        }
    }

    // Wheel only; clicks fall through to the indicators above.
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton
        onWheel: event => Hypr.cycleWorkspace(event.angleDelta.y < 0 ? 1 : -1)
    }
}
