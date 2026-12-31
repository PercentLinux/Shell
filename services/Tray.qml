pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.SystemTray

// StatusNotifier tray items. Thin wrapper so modules never talk to
// D-Bus directly (SPEC rule 3).
Singleton {
    readonly property var items: SystemTray.items
    readonly property int count: SystemTray.items.values.length
}
