import QtQuick
import QtQuick.Layouts

// Rounded container used for every group in the bar.
Rectangle {
    id: root

    default property alias content: layout.data
    property alias spacing: layout.spacing
    property int hPadding: 30

    implicitWidth: layout.implicitWidth + hPadding
    implicitHeight: Theme.pillHeight
    radius: Theme.radius
    color: Theme.surface

    RowLayout {
        id: layout
        anchors.centerIn: parent
        spacing: 4
    }
}
