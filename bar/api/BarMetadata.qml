import QtQuick

// Metadata is deliberately separate from the visual implementation.
// The registry can enumerate styles without constructing their windows.
QtObject {
    required property string id
    required property string name
    required property string version
    required property string entry
    property string description: ""
    property string author: "PercentLinux"
    property bool experimental: false
}
