import QtQuick
import Quickshell

// Clock pill. Click to flash the date for a few seconds.
Item {
    id: root

    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    property bool showDate: false

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Timer {
        id: revert
        interval: 4000
        onTriggered: root.showDate = false
    }

    Text {
        id: label
        anchors.centerIn: parent
        color: Theme.cyan
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
        font.weight: Font.Bold
        text: root.showDate
            ? Qt.formatDateTime(clock.date, "ddd d MMM")
            : Qt.formatDateTime(clock.date, "h:mm AP")
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            root.showDate = !root.showDate;
            if (root.showDate) revert.restart();
        }
    }
}
