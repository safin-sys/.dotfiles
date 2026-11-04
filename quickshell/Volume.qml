import QtQuick
import Quickshell.Services.Pipewire

// Volume: left click mutes, scroll adjusts.
Item {
    id: root

    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var audio: sink?.audio

    Text {
        id: label
        anchors.centerIn: parent
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
        font.weight: Font.Bold
        color: root.audio?.muted ? Theme.red : Theme.cyan
        text: {
            if (!root.audio) return "--";
            if (root.audio.muted) return "muted";
            return Math.round(root.audio.volume * 100) + "%";
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            if (!root.audio) return;
            root.audio.muted = !root.audio.muted;
        }
    }

    WheelHandler {
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onWheel: event => {
            if (!root.audio) return;
            const step = event.angleDelta.y > 0 ? 0.05 : -0.05;
            root.audio.volume = Math.max(0, Math.min(1.5, root.audio.volume + step));
        }
    }
}
