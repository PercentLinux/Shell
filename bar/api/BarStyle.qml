import QtQuick

// Contract implemented by every PercentShell bar style.
// A style owns presentation and interaction, never system access.
QtObject {
    id: root

    required property string styleId
    required property string displayName
    required property string version

    // The host injects a context object containing the target screen,
    // shared services, theme tokens and the style's resolved settings.
    required property var context

    // Styles expose a stable root item through their own entry component.
    // The engine controls activation and lifetime.
    property bool ready: false

    signal requestSettings()
    signal requestClose()
    signal requestLayoutReload()
}
