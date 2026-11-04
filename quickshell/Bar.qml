import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: root
    required property var modelData

    screen: modelData
    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: Theme.barHeight
    color: "transparent"
    exclusiveZone: Theme.barHeight

    margins {
        top: Theme.topMargin
        left: Theme.screenMargin
        right: Theme.screenMargin
    }

    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.namespace: "quickshell:bar"
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    Row {
        anchors.left: parent.left
        anchors.leftMargin: Theme.edgeMargin
        anchors.verticalCenter: parent.verticalCenter
        spacing: Theme.gap

        Pill { hPadding: 8; spacing: 6; Workspaces {} }
    }

    Pill {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter

        Clock {}
    }

    RowLayout {
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.rightMargin: Theme.edgeMargin
        spacing: Theme.gap

        Cava {}

        Pill {
            Layout.alignment: Qt.AlignVCenter
            Volume {}
        }

        Tray { Layout.alignment: Qt.AlignVCenter }
    }
}
