import QtQuick
import qs

// Толстый слайдер-«пилюля» с иконкой внутри заливки
Item {
    id: root
    property real value: 0          // 0..1
    property string icon
    property color accent: Theme.accent
    property bool dimmed: false
    signal moved(real v)
    signal iconClicked()

    implicitHeight: 38

    function clamp(v) { return Math.max(0, Math.min(1, v)) }

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: Theme.surface

        Rectangle {
            id: fill
            height: parent.height
            width: Math.max(height, parent.width * root.value)
            radius: height / 2
            color: root.dimmed ? Theme.muted : root.accent
            Behavior on width { enabled: !drag.pressed; NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
            Behavior on color { ColorAnimation { duration: 150 } }
        }
    }

    StyledText {
        id: iconLabel
        x: 13
        anchors.verticalCenter: parent.verticalCenter
        text: root.icon
        font.pixelSize: 16
        color: Theme.accentDark
    }

    StyledText {
        anchors.right: parent.right
        anchors.rightMargin: 14
        anchors.verticalCenter: parent.verticalCenter
        text: Math.round(root.value * 100) + "%"
        color: root.value > 0.9 ? Theme.accentDark : Theme.secondary
        font.pixelSize: 11
    }

    MouseArea {
        id: drag
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        function set(x) { root.moved(root.clamp(x / width)) }
        onPressed: m => set(m.x)
        onPositionChanged: m => { if (pressed) set(m.x) }
        onWheel: w => root.moved(root.clamp(root.value + (w.angleDelta.y > 0 ? 0.05 : -0.05)))
    }

    MouseArea {
        x: 0; width: 40; height: parent.height
        cursorShape: Qt.PointingHandCursor
        onClicked: root.iconClicked()
    }
}
