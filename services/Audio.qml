pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

// Default output and microphone state through PipeWire.
// Without a running PipeWire `available` is false and nothing is touched.
Singleton {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property PwNode source: Pipewire.defaultAudioSource

    readonly property bool available: sink !== null && sink.audio !== null
    readonly property real volume: available ? sink.audio.volume : 0
    readonly property bool muted: available ? sink.audio.muted : true
    readonly property bool micMuted: (source !== null && source.audio !== null) ? source.audio.muted : false

    readonly property real step: 0.05
    readonly property real maxVolume: 1.0

    readonly property string icon: {
        if (muted || volume <= 0)
            return "volume_off";
        if (volume < 0.34)
            return "volume_mute";
        if (volume < 0.67)
            return "volume_down";
        return "volume_up";
    }

    // PipeWire node properties are only valid while the node is tracked.
    PwObjectTracker {
        objects: [root.sink, root.source]
    }

    function setVolume(value: real): void {
        if (!available)
            return;
        sink.audio.muted = false;
        sink.audio.volume = Math.max(0, Math.min(maxVolume, value));
    }

    function changeVolume(delta: real): void {
        setVolume(volume + delta);
    }

    function toggleMute(): void {
        if (available)
            sink.audio.muted = !sink.audio.muted;
    }

    function toggleMicMute(): void {
        if (source !== null && source.audio !== null)
            source.audio.muted = !source.audio.muted;
    }
}
