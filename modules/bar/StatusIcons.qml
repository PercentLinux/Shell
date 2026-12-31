import QtQuick
import qs.core
import qs.components
import qs.services

// Network, volume and battery in one pill.
// Audio: left click mutes, middle click mutes mic, wheel changes volume.
// Network: click refreshes the state immediately.
Rectangle {
    id: root

    implicitWidth: row.implicitWidth + Tokens.spacingXs * 2
    implicitHeight: Tokens.barItemHeight
    radius: Tokens.radiusFull
    color: Theme.surfaceContainerLow

    Row {
        id: row

        anchors.centerIn: parent
        spacing: Tokens.spacingXs

        Button {
            visible: Config.barShowNetwork
            padding: Tokens.spacingXs

            onClicked: button => {
                if (button === Qt.LeftButton)
                    Network.refresh();
            }

            Icon {
                name: Network.icon
                color: Network.connected ? Theme.surfaceText : Theme.surfaceTextVariant
            }
        }

        Button {
            visible: Config.barShowAudio
            padding: Tokens.spacingXs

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
            visible: Config.barShowBattery && Battery.present
            padding: Tokens.spacingXs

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
