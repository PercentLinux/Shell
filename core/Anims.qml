pragma Singleton

import QtQuick
import Quickshell

// Shared motion language. Use these curves and durations for every
// animation so panels, hovers and workspace changes feel the same.
//
// Usage in a module:
//   Behavior on opacity {
//       NumberAnimation {
//           duration: Anims.durMedium
//           easing.type: Easing.BezierSpline
//           easing.bezierCurve: Anims.standard
//       }
//   }
Singleton {
    // Cubic bezier control points in QML format: [x1, y1, x2, y2, 1, 1]
    readonly property list<real> standard: [0.2, 0.0, 0.0, 1.0, 1.0, 1.0]
    readonly property list<real> emphasized: [0.05, 0.7, 0.1, 1.0, 1.0, 1.0]
    readonly property list<real> decelerate: [0.0, 0.0, 0.0, 1.0, 1.0, 1.0]
    readonly property list<real> accelerate: [0.3, 0.0, 1.0, 1.0, 1.0, 1.0]

    // Durations in milliseconds, scaled by animScale in config.json.
    // With animScale = 0 every duration becomes 0 (no animation).
    readonly property int durShort: Math.round(150 * Config.animScale)
    readonly property int durMedium: Math.round(300 * Config.animScale)
    readonly property int durLong: Math.round(500 * Config.animScale)
}
