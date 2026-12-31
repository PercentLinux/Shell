pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.SystemTray

// StatusNotifier tray items. Modules go through this service instead of
// importing SystemTray directly (SPEC rule 3).
Singleton {
    readonly property var items: SystemTray.items
    readonly property int count: SystemTray.items.values.length
}
