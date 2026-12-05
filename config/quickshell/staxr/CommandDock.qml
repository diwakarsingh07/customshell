import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: dock
    anchors { bottom: true; right: true }
    margins { bottom: 10; right: 12 }
    implicitWidth: expanded ? 320 : 128
    implicitHeight: expanded ? 132 : 32
    color: "transparent"
    exclusiveZone: 0
    WlrLayershell.layer: WlrLayer.Top
    property bool expanded: false

    Rectangle {
        anchors.fill: parent
        color: "#f0091822"
        border.color: "#367282"
        Rectangle { width: 4; height: parent.height; color: "#ff776c" }
        ColumnLayout {
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 8
            spacing: 0
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 30
                color: toggle.containsMouse ? "#20404c" : "transparent"
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: dock.expanded ? "COMMAND DECK   [−]" : "DECK   [+]"
                    color: "#86f0f5"; font.family: "monospace"; font.bold: true
                }
                MouseArea {
                    id: toggle
                    anchors.fill: parent; hoverEnabled: true
                    onClicked: dock.expanded = !dock.expanded
                }
            }
            GridLayout {
                visible: dock.expanded
                Layout.fillWidth: true
                Layout.fillHeight: true
                columns: 2
                rowSpacing: 2; columnSpacing: 4
                Repeater {
                    model: [
                        {title: "APPLICATIONS", cmd: ["rofi", "-show", "drun", "-theme", Quickshell.env("HOME") + "/.config/rofi/customshell.rasi"]},
                        {title: "TERMINAL", cmd: ["ghostty"]},
                        {title: "FILES", cmd: ["ghostty", "-e", "yazi"]},
                        {title: "TELEMETRY", cmd: ["ghostty", "-e", "btop"]},
                        {title: "AUDIO SPECTRUM", cmd: ["ghostty", "-e", "cava"]},
                        {title: "LOCK SESSION", cmd: ["loginctl", "lock-session"]}
                    ]
                    Rectangle {
                        required property var modelData
                        Layout.fillWidth: true; Layout.fillHeight: true
                        color: hit.containsMouse ? "#234652" : "#122934"
                        Text {
                            anchors.centerIn: parent; text: modelData.title
                            color: "#d6edf1"; font.family: "monospace"; font.pixelSize: 11
                        }
                        MouseArea {
                            id: hit
                            anchors.fill: parent; hoverEnabled: true
                            onClicked: {
                                Quickshell.execDetached(modelData.cmd)
                                dock.expanded = false
                            }
                        }
                    }
                }
            }
        }
    }
}
