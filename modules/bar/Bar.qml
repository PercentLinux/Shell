import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.core

// Placeholder bar for step 1: proves that Theme, Tokens and Anims work.
// The real bar (workspaces, tray, status icons) comes in step 2.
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

        SystemClock {
            id: clock
            precision: SystemClock.Minutes
        }

        Rectangle {
            id: bg
            anchors {
                fill: parent
                margins: Tokens.spacingXs
            }
            radius: Tokens.radiusMedium
            color: Theme.surface
            border.width: 1
            border.color: Theme.surfaceContainerHigh

            // Fade in on start so the shared motion curves are visible.
            opacity: 0
            Component.onCompleted: opacity = 1
            Behavior on opacity {
                NumberAnimation {
                    duration: Anims.durMedium
                    easing.type: Easing.BezierSpline
                    easing.bezierCurve: Anims.standard
                }
            }

            RowLayout {
                anchors {
                    fill: parent
                    leftMargin: Tokens.spacingLg
                    rightMargin: Tokens.spacingLg
                }
                spacing: Tokens.spacingMd

                Rectangle {
                    implicitWidth: Tokens.spacingSm
                    implicitHeight: Tokens.spacingSm
                    radius: Tokens.radiusFull
                    color: Theme.primary
                }

                Text {
                    text: "Percent"
                    color: Theme.surfaceText
                    font.family: Tokens.fontText
                    font.pixelSize: Tokens.fontBody
                    font.weight: Font.DemiBold
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: Qt.formatDateTime(clock.date, "ddd d MMM  hh:mm")
                    color: Theme.surfaceTextVariant
                    font.family: Tokens.fontText
                    font.pixelSize: Tokens.fontBody
                }
            }
        }
    }
}
