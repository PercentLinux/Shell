import QtQuick
import Quickshell
import qs.core
import qs.components

// Date and time in the format set by bar.clockFormat in config.json.
Rectangle {
    id: root

    // Tick every second only when the format shows seconds.
    readonly property bool showsSeconds: Config.barClockFormat.indexOf("s") >= 0

    implicitWidth: contentRow.implicitWidth + Tokens.spacingMd * 2
    implicitHeight: Tokens.barItemHeight
    radius: Tokens.radiusFull
    color: Theme.surfaceContainerLow

    SystemClock {
        id: clock

        precision: root.showsSeconds ? SystemClock.Seconds : SystemClock.Minutes
    }

    Row {
        id: contentRow

        anchors.centerIn: parent
        spacing: Tokens.spacingSm

        Icon {
            name: "schedule"
            size: Tokens.iconSm
            color: Theme.primary
            anchors.verticalCenter: parent.verticalCenter
        }

        Label {
            text: Qt.formatDateTime(clock.date, Config.barClockFormat)
            font.weight: Font.DemiBold
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
