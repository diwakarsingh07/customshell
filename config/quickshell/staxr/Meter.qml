import QtQuick

Item {
    id: dial
    required property string label
    required property int reading
    property bool adjustable: false
    property int preview: -1
    property int level: preview >= 0 ? preview : reading
    signal setLevel(int value)
    implicitWidth: 56
    implicitHeight: 60
    onLevelChanged: face.requestPaint()
    Canvas {
        id: face
        anchors.fill: parent
        onPaint: {
            const c = getContext("2d")
            c.clearRect(0,0,width,height)
            const start = Math.PI * 0.75, sweep = Math.PI * 1.5
            function arc(fraction, color, stroke, radius) {
                c.beginPath()
                c.arc(width/2,28,radius,start,start+sweep*fraction)
                c.strokeStyle=color
                c.lineWidth=stroke
                c.stroke()
            }
            arc(1,"#28424e",3,21)
            arc(1,"#34535c",1,25)
            if (dial.level >= 0)
                arc(dial.level/100, dial.adjustable ? (dial.level < 40 ? "#5ee29f" : dial.level < 75 ? "#ffce66" : "#ff656b") : "#5ce2fa",3,21)
        }
    }
    Text { anchors.horizontalCenter: parent.horizontalCenter; y: 19; text: level < 0 ? "—" : level; color: "#dbfaff"; font.family: "monospace"; font.bold: true }
    Text { anchors.horizontalCenter: parent.horizontalCenter; y: 46; text: label; color: "#8fb8c8"; font.family: "monospace"; font.pixelSize: 10 }
    MouseArea {
        anchors.fill: parent
        enabled: dial.adjustable && dial.reading >= 0
        function positionLevel(x,y) {
            let angle = (Math.atan2(y-28,x-width/2)*180/Math.PI-135+360)%360
            if (angle > 270) angle = angle < 315 ? 270 : 0
            return Math.round(angle/2.7)
        }
        onPressed: mouse => dial.preview = positionLevel(mouse.x,mouse.y)
        onPositionChanged: mouse => { if (pressed) dial.preview = positionLevel(mouse.x,mouse.y) }
        onReleased: { dial.setLevel(dial.preview); dial.preview = -1 }
        onCanceled: dial.preview = -1
    }
}
