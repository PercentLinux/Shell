pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.UPower

// Laptop battery through UPower. `present` is false on desktops and when
// UPower is not running, so the bar can hide the battery item.
Singleton {
    id: root

    // UPower.displayDevice is never null, but may not be initialised yet.
    readonly property UPowerDevice device: UPower.displayDevice

    readonly property bool present: device.ready && device.isLaptopBattery
    // 0-100
    readonly property int percent: present ? Math.round(device.percentage * 100) : 0
    readonly property bool charging: present && (device.state === UPowerDeviceState.Charging || device.state === UPowerDeviceState.PendingCharge)
    readonly property bool full: present && device.state === UPowerDeviceState.FullyCharged

    readonly property int lowThreshold: 20
    readonly property bool low: present && !charging && !full && percent <= lowThreshold

    readonly property string icon: {
        if (!present)
            return "battery_unknown";
        if (charging)
            return "battery_charging_full";
        if (percent >= 95)
            return "battery_full";
        if (percent >= 80)
            return "battery_6_bar";
        if (percent >= 65)
            return "battery_5_bar";
        if (percent >= 50)
            return "battery_4_bar";
        if (percent >= 35)
            return "battery_3_bar";
        if (percent >= 20)
            return "battery_2_bar";
        if (percent >= 10)
            return "battery_1_bar";
        return "battery_alert";
    }
}
