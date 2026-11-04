import QtQuick
import Quickshell
import Quickshell.Services.SystemTray

// System tray. Left click activates, right click opens the item's menu.
Pill {
    id: root

    visible: SystemTray.items.values.length > 0
    hPadding: 8
    spacing: 2

    Repeater {
        model: SystemTray.items

        delegate: Item {
            id: entry
            required property var modelData

            implicitWidth: 16
            implicitHeight: 16

            Image {
                anchors.fill: parent
                source: Quickshell.iconPath(entry.modelData.icon, true)
                sourceSize.width: 16
                sourceSize.height: 16
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                cursorShape: Qt.PointingHandCursor
                onClicked: event => {
                    if (event.button === Qt.LeftButton) entry.modelData.activate();
                    else if (entry.modelData.hasMenu) menu.open();
                }
            }

            QsMenuAnchor {
                id: menu
                menu: entry.modelData.menu
                anchor.item: entry
                anchor.rect.x: 0
                anchor.rect.y: entry.height
            }
        }
    }
}
