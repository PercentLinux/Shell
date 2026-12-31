import QtQuick
import Quickshell
import qs.core
import qs.components

// Date and time in the format set by bar.clockFormat in config.json.
Label {
    id: root

    // Tick every second only when the format shows seconds.
    readonly property bool showsSeconds: Config.barClockFormat.indexOf("s") >= 0

    text: Qt.formatDateTime(clock.date, Config.barClockFormat)
    font.weight: Font.DemiBold

    SystemClock {
        id: clock

        precision: root.showsSeconds ? SystemClock.Seconds : SystemClock.Minutes
    }
}
