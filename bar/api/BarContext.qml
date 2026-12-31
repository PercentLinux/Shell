import QtQuick

// Read-only-by-convention dependencies supplied by BarEngine.
// Keep this surface small: styles should consume services, not instantiate them.
QtObject {
    required property var screen
    required property var services
    required property var theme
    required property var tokens
    required property var animations
    required property var settings

    // Engine-owned identity, useful for per-monitor configuration.
    required property string screenName
}
