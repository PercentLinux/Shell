pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

// Hyprland IPC: workspaces, active window and workspace switching.
// Outside Hyprland (for example CI on sway) `available` is false, bindings
// fall back to neutral values and dispatch calls are no-ops.
Singleton {
    id: root

    readonly property bool available: Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") !== ""

    // Title of the focused window, empty when nothing is focused.
    readonly property string activeTitle: {
        if (!available)
            return "";
        const top = Hyprland.activeToplevel;
        return top ? (top.title || "") : "";
    }

    // Highest regular workspace id that exists now (special workspaces are negative).
    readonly property int highestWorkspace: {
        if (!available)
            return 0;
        const list = Hyprland.workspaces.values;
        let highest = 0;
        for (let i = 0; i < list.length; i++) {
            if (list[i].id > highest)
                highest = list[i].id;
        }
        return highest;
    }

    function workspaceExists(id: int): bool {
        if (!available)
            return false;
        const list = Hyprland.workspaces.values;
        for (let i = 0; i < list.length; i++) {
            if (list[i].id === id)
                return true;
        }
        return false;
    }

    // Workspace shown on the given screen, 0 when unknown.
    function activeWorkspaceId(screen): int {
        if (!available)
            return 0;
        const monitor = Hyprland.monitorFor(screen);
        if (monitor && monitor.activeWorkspace)
            return monitor.activeWorkspace.id;
        if (Hyprland.focusedWorkspace)
            return Hyprland.focusedWorkspace.id;
        return 0;
    }

    function focusWorkspace(id: int): void {
        if (available && id > 0)
            Hyprland.dispatch("workspace " + id);
    }

    // step > 0 goes to the next workspace, step < 0 to the previous one.
    function cycleWorkspace(step: int): void {
        if (available)
            Hyprland.dispatch(step > 0 ? "workspace e+1" : "workspace e-1");
    }
}
