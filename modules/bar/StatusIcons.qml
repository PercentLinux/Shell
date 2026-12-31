import QtQuick
import qs.core
import qs.components
import qs.services

// Network, volume and battery in one pill.
// Volume: click mutes, scrolling changes the level.
Rectangle {
    id: root

    implicitWidth: row.implicitWidth + Tokens.spacingXs * 2
    implicitHeight: Tokens.barItemHeight
    radius: Tokens.radiusFull
    color: Theme.surfaceContainerLow

    Row {
        id: row

        anchors.centerIn: parent

        Button {
            Icon {
                name: Network.icon
                color: Network.connected ? Theme.surfaceText : Theme.surfaceTextVariant
            }
        }

        Button {
            onClicked: button => {
                if (button === Qt.LeftButton)
                    Audio.toggleMute();
                else if (button === Qt.MiddleButton)
                    Audio.toggleMicMute();
            }
            onScrolled: delta => Audio.changeVolume(delta > 0 ? Audio.step : -Audio.step)

            Icon {
                name: Audio.icon
                color: Audio.muted ? Theme.surfaceTextVariant : Theme.surfaceText
            }

            Label {
                visible: Audio.available && !Audio.muted
                text: Math.round(Audio.volume * 100) + "%"
            }
        }

        Button {
            visible: Battery.present

            Icon {
                name: Battery.icon
                color: Battery.low ? Theme.error : (Battery.charging ? Theme.primary : Theme.surfaceText)
            }

            Label {
                text: Battery.percent + "%"
                color: Battery.low ? Theme.error : Theme.surfaceText
            }
        }
    }
}
