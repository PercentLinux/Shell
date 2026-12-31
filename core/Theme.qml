pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Single source of every color in the shell.
// Defaults below are the built-in "Percent" preset. When themeSource is
// "matugen", values are read live from ~/.config/percent/colors.json,
// which matugen writes from the user's wallpaper or a seed color.
// Modules must only use these properties, never raw color values.
Singleton {
    id: root

    readonly property bool dynamic: Config.themeSource === "matugen"

    readonly property color primary: dynamic ? file.primary : preset.primary
    readonly property color primaryText: dynamic ? file.primaryText : preset.primaryText
    readonly property color secondary: dynamic ? file.secondary : preset.secondary

    readonly property color surface: dynamic ? file.surface : preset.surface
    readonly property color surfaceContainerLow: dynamic ? file.surfaceContainerLow : preset.surfaceContainerLow
    readonly property color surfaceContainer: dynamic ? file.surfaceContainer : preset.surfaceContainer
    readonly property color surfaceContainerHigh: dynamic ? file.surfaceContainerHigh : preset.surfaceContainerHigh

    readonly property color surfaceText: dynamic ? file.surfaceText : preset.surfaceText
    readonly property color surfaceTextVariant: dynamic ? file.surfaceTextVariant : preset.surfaceTextVariant
    readonly property color outline: dynamic ? file.outline : preset.outline
    readonly property color error: dynamic ? file.error : preset.error

    // Built-in Percent preset. The four brand colors come from SPEC.md;
    // the accent and text colors are placeholders to be tuned.
    readonly property QtObject preset: QtObject {
        readonly property string primary: "#E0B98A"
        readonly property string primaryText: "#3A2A12"
        readonly property string secondary: "#C7B299"
        readonly property string surface: "#1A160F"
        readonly property string surfaceContainerLow: "#241E16"
        readonly property string surfaceContainer: "#30271E"
        readonly property string surfaceContainerHigh: "#4C4136"
        readonly property string surfaceText: "#EDE0D0"
        readonly property string surfaceTextVariant: "#CDBFAE"
        readonly property string outline: "#6D5E4F"
        readonly property string error: "#FFB4AB"
    }

    FileView {
        path: Quickshell.env("HOME") + "/.config/percent/colors.json"
        watchChanges: true
        onFileChanged: reload()

        // JsonAdapter holds hex strings; the color properties above convert them.
        // Keys match matugen/colors.template.json. Missing keys keep the
        // preset values so a partial file never produces transparent UI.
        adapter: JsonAdapter {
            id: file

            property string primary: root.preset.primary
            property string primaryText: root.preset.primaryText
            property string secondary: root.preset.secondary
            property string surface: root.preset.surface
            property string surfaceContainerLow: root.preset.surfaceContainerLow
            property string surfaceContainer: root.preset.surfaceContainer
            property string surfaceContainerHigh: root.preset.surfaceContainerHigh
            property string surfaceText: root.preset.surfaceText
            property string surfaceTextVariant: root.preset.surfaceTextVariant
            property string outline: root.preset.outline
            property string error: root.preset.error
        }
    }
}
