pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

// Hyprland IPC: workspaces, active window and workspace switching.
// When Hyprland is not running (for example CI on sway) everything is
// empty and the functions do nothing; the Hyprland singleton is never
// touched in that case.
Singleton {
    id: root

    readonly property bool available: !!Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE")

    // Title of the focused window, empty when nothing is focused.
    readonly property string activeTitle: available ? (Hyprland.activeToplevel?.title ?? "") : ""

    // Highest regular workspace id that exists now (special workspaces are negative).
    readonly property int highestWorkspace: {
        if (!available)
            return 0;
        const list = Hyprland.workspaces.values;
        let top = 0;
        for (let i = 0; i < list.length; i++)
            top = Math.max(top, list[i].id);
        return top;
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
        return monitor?.activeWorkspace?.id ?? Hyprland.focusedWorkspace?.id ?? 0;
    }

    function focusWorkspace(id: int): void {
        if (available)
            Hyprland.dispatch("workspace " + id);
    }

    // step > 0 goes to the next existing workspace, step < 0 to the previous one.
    function cycleWorkspace(step: int): void {
        if (available)
            Hyprland.dispatch("workspace " + (step > 0 ? "e+1" : "e-1"));
    }
}
