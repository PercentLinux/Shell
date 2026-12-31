pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Reads config.json from the shell directory and reloads it live on change.
Singleton {
    id: root

    // 0 disables every animation, 1 is normal speed, 2 is twice as slow.
    readonly property real animScale: adapter.animScale
    // "preset" = built-in Percent colors, "matugen" = ~/.config/percent/colors.json
    readonly property string themeSource: adapter.themeSource
    readonly property var modules: adapter.modules

    // Bar options
    readonly property int barWorkspaceCount: adapter.bar.workspaceCount
    readonly property bool barShowActiveWindow: adapter.bar.showActiveWindow
    readonly property bool barShowTray: adapter.bar.showTray
    readonly property bool barShowAudio: adapter.bar.showAudio
    readonly property bool barShowNetwork: adapter.bar.showNetwork
    readonly property bool barShowBattery: adapter.bar.showBattery
    // Qt date format, for example "ddd d MMM  hh:mm"
    readonly property string barClockFormat: adapter.bar.clockFormat

    function moduleEnabled(name: string): bool {
        return adapter.modules[name] === true;
    }

    FileView {
        path: Quickshell.shellPath("config.json")
        watchChanges: true
        onFileChanged: reload()

        adapter: JsonAdapter {
            id: adapter

            property real animScale: 1.0
            property string themeSource: "preset"
            property JsonObject modules: JsonObject {
                property bool bar: true
                property bool launcher: false
                property bool overview: false
                property bool notifications: false
                property bool osd: false
                property bool controlcenter: false
                property bool lock: false
            }
            property JsonObject bar: JsonObject {
                property int workspaceCount: 5
                property bool showActiveWindow: true
                property bool showTray: true
                property bool showAudio: true
                property bool showNetwork: true
                property bool showBattery: true
                property string clockFormat: "ddd d MMM  hh:mm"
            }
        }
    }
}
