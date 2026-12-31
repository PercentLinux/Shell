pragma Singleton

import QtQuick
import Quickshell

// Fixed scales for size, shape and type. No module uses a raw number
// for radius, spacing or font size; it picks one of these.
Singleton {
    // Corner radius
    readonly property int radiusSmall: 8
    readonly property int radiusMedium: 14
    readonly property int radiusLarge: 22
    readonly property int radiusFull: 999

    // Spacing
    readonly property int spacingXs: 4
    readonly property int spacingSm: 8
    readonly property int spacingMd: 12
    readonly property int spacingLg: 16
    readonly property int spacingXl: 24

    // Font families: one for text, one for icons (Material Symbols)
    readonly property string fontText: "Inter"
    readonly property string fontIcon: "Material Symbols Rounded"

    // Font sizes
    readonly property int fontCaption: 11
    readonly property int fontBody: 13
    readonly property int fontTitle: 16
    readonly property int fontHeadline: 22

    // Icon sizes
    readonly property int iconSm: 16
    readonly property int iconMd: 20

    // Borders
    readonly property int borderWidth: 1

    // Layout
    readonly property int barHeight: 40
    readonly property int barItemHeight: 28
    readonly property int panelMargin: 8

    // Bar details
    readonly property int indicatorSize: 8
    readonly property int indicatorActiveWidth: 24
    readonly property int activeWindowMaxWidth: 360

    // Interaction
    readonly property real pressScale: 0.94

    // Elevation: shadow radius and opacity per level (0 = none)
    readonly property var shadowRadius: [0, 8, 16, 28]
    readonly property var shadowOpacity: [0, 0.18, 0.26, 0.34]
}
