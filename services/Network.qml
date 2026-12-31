pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Connection state from NetworkManager (nmcli). If nmcli is missing the
// state stays "none". Updates on `nmcli monitor` events and every 15 s
// (for Wi-Fi signal strength).
Singleton {
    id: root

    // "wifi", "ethernet" or "none"
    property string kind: "none"
    property string ssid: ""
    // Wi-Fi signal strength, 0-100 (not named "signal": reserved word in QML)
    property int strength: 0

    readonly property bool connected: kind !== "none"

    readonly property string icon: {
        if (kind === "ethernet")
            return "lan";
        if (kind === "wifi") {
            if (strength >= 75)
                return "network_wifi";
            if (strength >= 50)
                return "network_wifi_3_bar";
            if (strength >= 25)
                return "network_wifi_2_bar";
            return "network_wifi_1_bar";
        }
        return "wifi_off";
    }

    function refresh(): void {
        if (!statusProc.running)
            statusProc.running = true;
    }

    // Input: device status lines ("wifi:connected"), a "--" line, then
    // Wi-Fi list lines ("*:72:My\:SSID"; only the in-use line starts with "*").
    function parse(text: string): void {
        let section = 0;
        let ethernet = false;
        let wifi = false;
        let name = "";
        let level = 0;

        for (const line of text.split("\n")) {
            if (line === "--") {
                section = 1;
                continue;
            }
            if (line === "")
                continue;

            if (section === 0) {
                if (line === "ethernet:connected")
                    ethernet = true;
                else if (line === "wifi:connected")
                    wifi = true;
            } else if (line.startsWith("*:")) {
                const rest = line.slice(2);
                const sep = rest.indexOf(":");
                level = parseInt(rest.slice(0, sep)) || 0;
                name = rest.slice(sep + 1).replace(/\\:/g, ":");
            }
        }

        kind = ethernet ? "ethernet" : (wifi ? "wifi" : "none");
        ssid = kind === "wifi" ? name : "";
        strength = kind === "wifi" ? level : 0;
    }

    Process {
        id: statusProc

        command: ["sh", "-c", "command -v nmcli >/dev/null 2>&1 || exit 0; " + "nmcli -t -f TYPE,STATE device status; echo --; " + "nmcli -t -f IN-USE,SIGNAL,SSID device wifi list --rescan no"]

        stdout: StdioCollector {
            onStreamFinished: root.parse(text)
        }
    }

    Process {
        running: true
        command: ["sh", "-c", "command -v nmcli >/dev/null 2>&1 || exit 0; exec nmcli monitor"]

        stdout: SplitParser {
            onRead: debounce.restart()
        }
    }

    Timer {
        id: debounce

        interval: 300
        onTriggered: root.refresh()
    }

    Timer {
        interval: 15000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.refresh()
    }
}
