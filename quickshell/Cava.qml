import QtQuick
import Quickshell
import Quickshell.Io

// Audio visualiser driven by cava: bottom-anchored bars spanning the bar's content height.
Item {
    id: root

    readonly property int barCount: 10
    property string levels: ""

    implicitWidth: bars.implicitWidth
    implicitHeight: Theme.pillHeight

    Process {
        id: cava
        running: true
        command: ["cava", "-p", Theme.configDir + "/cava.conf"]

        stdout: SplitParser {
            onRead: data => {
                // cava prints one frame per line; strip delimiters and keep digits
                const digits = data.replace(/[^0-7]/g, "");
                if (digits.length > 0) root.levels = digits;
            }
        }

        onExited: retry.start()
    }

    Timer {
        id: retry
        interval: 3000
        onTriggered: cava.running = true
    }

    Row {
        id: bars
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 1
        spacing: 3

        Repeater {
            model: root.barCount

            Item {
                id: slot
                required property int index

                readonly property int level: root.levels.length > index ? parseInt(root.levels[index]) : 0

                width: 4
                height: 22

                Rectangle {
                    anchors.bottom: parent.bottom
                    width: parent.width
                    height: Math.max(3, slot.level / 7 * parent.height)
                    radius: 1
                    color: Theme.cyan

                    Behavior on height {
                        NumberAnimation { duration: 70; easing.type: Easing.OutQuad }
                    }
                }
            }
        }
    }
}
