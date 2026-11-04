import QtQuick
import Quickshell.Hyprland

// Workspace switcher: 一..五 always, plus any workspace above 5 once it exists.
Row {
    id: root

    spacing: 6

    readonly property var ids: {
        const ids = new Set([1, 2, 3, 4, 5]);
        for (const ws of Hyprland.workspaces.values) {
            if (ws.id > 0) ids.add(ws.id);
        }
        return Array.from(ids).sort((a, b) => a - b);
    }

    readonly property list<string> numerals: ["一", "二", "三", "四", "五", "六", "七", "八", "九", "十"]

    Repeater {
        model: root.ids

        Rectangle {
            id: button
            required property int modelData

            readonly property int wsId: modelData
            readonly property bool focused: Hyprland.focusedWorkspace?.id === wsId

            width: focused ? 50 : 26
            height: 18
            radius: Theme.radius
            color: focused ? Theme.blue : (hover.containsMouse ? Theme.green : Theme.bg)
            opacity: focused || hover.containsMouse ? 1 : 0.9

            Behavior on width {
                NumberAnimation { duration: 300; easing.type: Easing.OutBack }
            }

            Behavior on color {
                ColorAnimation { duration: 200 }
            }

            Text {
                anchors.centerIn: parent
                text: button.wsId <= 10 ? root.numerals[button.wsId - 1] : button.wsId
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 13
                font.weight: Font.Bold
            }

            MouseArea {
                id: hover
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${button.wsId} })`)
            }
        }
    }
}
