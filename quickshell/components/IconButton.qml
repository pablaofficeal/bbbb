import QtQuick
import qs

Rectangle {
    id: root
    property string icon
    property color iconColor: Theme.text
    property color activeColor: Theme.accent
    property int size: 28
    property int iconSize: 15
    property bool active: false
    readonly property bool hovered: area.containsMouse
    signal clicked(var mouse)
    signal wheel(var wheel)

    implicitWidth: Math.max(size, label.implicitWidth + 14)
    implicitHeight: size
    radius: 9
    color: active ? activeColor : hovered ? Theme.hover : "transparent"
    Behavior on color { ColorAnimation { duration: 150 } }

    StyledText {
        id: label
        anchors.centerIn: parent
        text: root.icon
        color: root.active ? Theme.accentDark : root.iconColor
        font.pixelSize: root.iconSize
        Behavior on color { ColorAnimation { duration: 150 } }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.AllButtons
        cursorShape: Qt.PointingHandCursor
        onClicked: m => root.clicked(m)
        onWheel: w => root.wheel(w)
    }
}
