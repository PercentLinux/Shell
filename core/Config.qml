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
        }
    }
}
