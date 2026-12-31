import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.core

// One bar per screen. Left: workspaces and active window.
// Center: clock. Right: tray and status icons.
// All data comes from services/, all look from Theme, Tokens and Anims.
Variants {
    model: Quickshell.screens

    PanelWindow {
        id: win

        required property var modelData
        screen: modelData

        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: Tokens.barHeight
        color: "transparent"

        WlrLayershell.namespace: "percent-bar"

        Rectangle {
            id: bg

            anchors {
                fill: parent
                margins: Tokens.spacingXs
            }
            radius: Tokens.radiusMedium
            color: Theme.surface
            border.width: Tokens.borderWidth
            border.color: Theme.surfaceContainerHigh

            // Fade in on start with the shared motion curve.
            opacity: 0
            Component.onCompleted: opacity = 1
            Behavior on opacity {
                NumberAnimation {
                    duration: Anims.durMedium
                    easing.type: Easing.BezierSpline
                    easing.bezierCurve: Anims.standard
                }
            }

            // Left group stops before the clock so long titles elide, never overlap.
            RowLayout {
                anchors {
                    left: parent.left
                    right: clock.left
                    verticalCenter: parent.verticalCenter
                    leftMargin: Tokens.spacingSm
                    rightMargin: Tokens.spacingMd
                }
                spacing: Tokens.spacingMd

                Workspaces {
                    targetScreen: win.modelData
                }

                ActiveWindow {
                    visible: Config.barShowActiveWindow
                    Layout.fillWidth: true
                    Layout.maximumWidth: Tokens.activeWindowMaxWidth
                }

                Item {
                    Layout.fillWidth: true
                }
            }

            Clock {
                id: clock

                anchors.centerIn: parent
            }

            RowLayout {
                anchors {
                    right: parent.right
                    verticalCenter: parent.verticalCenter
                    rightMargin: Tokens.spacingSm
                }
                spacing: Tokens.spacingSm

                TrayArea {}

                StatusIcons {}
            }
        }
    }
}
