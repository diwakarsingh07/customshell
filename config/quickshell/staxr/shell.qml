import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

ShellRoot {
    PanelWindow {
        anchors { top: true; left: true; right: true }
        implicitHeight: 68
        color: "transparent"
        property var sample: ({})
        Process {
            id: probe
            command: ["python3", Qt.resolvedUrl("status.py").toString().replace(/^file:\/\//, "")]
            stdout: SplitParser { onRead: line => sample = JSON.parse(line) }
        }
        Timer { interval: 1000; running: true; repeat: true; triggeredOnStart: true; onTriggered: probe.running = true }
        Canvas {
            anchors.fill: parent
            onPaint: {
                const c = getContext("2d")
                c.clearRect(0, 0, width, height)
                function plate(points) {
                    c.beginPath()
                    c.moveTo(points[0], points[1])
                    for (let i = 2; i < points.length; i += 2) c.lineTo(points[i], points[i+1])
                    c.closePath()
                    c.fillStyle = "#0c1b25"
                    c.fill()
                    c.strokeStyle = "#48747d"
                    c.stroke()
                }
                if (width > 820) {
                    plate([0,0,548,0,548,37,520,65,14,65,0,51])
                    plate([width-236,0,width,0,width,52,width-14,65,width-214,65,width-236,43])
                } else plate([0,0,width,0,width,54,width-12,66,12,66,0,54])
                c.fillStyle = "#ff795d"
                c.fillRect(18, 61, 66, 3)
            }
        }
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 18
            anchors.rightMargin: 18
            spacing: 12
            Text { text: "STAXR"; font.family: "monospace"; font.bold: true; font.pixelSize: 22; font.italic: true; font.letterSpacing: 2; color: "#8af7ff" }
            Repeater {
                model: 5
                Rectangle {
                    required property int index
                    property bool active: Hyprland.focusedWorkspace?.id === index + 1
                    implicitWidth: 26; implicitHeight: 28
                    color: active ? "#19424d" : "transparent"
                    Rectangle { anchors.bottom: parent.bottom; width: parent.width; height: 2; color: active ? "#65f6ff" : "#22404c" }
                    Text { anchors.centerIn: parent; text: parent.index + 1; color: "#afdfeb"; font.family: "monospace" }
                    MouseArea { anchors.fill: parent; onClicked: Hyprland.dispatch("workspace " + (index + 1)) }
                }
            }
            Column {
                visible: parent.width > 760
                spacing: 5
                Repeater {
                    model: ["CPU", "RAM"]
                    Row {
                        required property string modelData
                        property int usage: sample[modelData] ?? -1
                        spacing: 3
                        Text { text: modelData; color: "#b7d3dc"; font.family: "monospace"; font.pixelSize: 10; width: 28 }
                        Repeater {
                            model: 16
                            Rectangle {
                                required property int index
                                width: 5; height: 9
                                rotation: 10
                                color: index < Math.ceil(parent.usage * 0.16)
                                       ? (parent.modelData === "CPU" ? "#ff776c" : "#4de3ed") : "#253d49"
                            }
                        }
                        Text { text: usage < 0 ? "—" : usage + "%"; color: "#b7d3dc"; font.pixelSize: 10 }
                    }
                }
            }
            Item { Layout.fillWidth: true }
            Repeater {
                model: parent.width > 760 ? ["VOL", "LUX"] : ["CPU", "RAM", "VOL", "LUX"]
                Meter {
                    required property string modelData
                    label: modelData
                    reading: sample[modelData] ?? -1
                    adjustable: modelData === "VOL" || modelData === "LUX"
                    onSetLevel: value => {
                        if (modelData === "VOL")
                            Quickshell.execDetached(["wpctl","set-volume","@DEFAULT_AUDIO_SINK@",value + "%"])
                        else
                            Quickshell.execDetached(["brightnessctl","set",Math.max(1,value) + "%"])
                    }
                }
            }
            Text { text: sample.time ?? "--:--"; font.family: "monospace"; color: "#d6faff"; font.pixelSize: 17 }
        }
    }
    CommandDock {}
}
