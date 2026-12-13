import QtQuick
import QtQuick.Layouts
import qs

// Группа модулей на панели: без подложки, подсветка только при наведении
Rectangle {
    id: root
    default property alias content: layout.data
    property int padding: 10
    property alias spacing: layout.spacing
    property bool hoverable: false
    readonly property bool hovered: area.containsMouse
    signal clicked(var mouse)
    signal wheel(var wheel)

    implicitWidth: layout.implicitWidth + padding * 2
    implicitHeight: Theme.barHeight - 8
    radius: 8
    color: hoverable && area.containsMouse ? Theme.hover : "transparent"
    clip: true

    Behavior on implicitWidth { NumberAnimation { duration: Theme.anim; easing.type: Easing.OutCubic } }
    Behavior on color { ColorAnimation { duration: 150 } }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.AllButtons
        cursorShape: root.hoverable ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: m => root.clicked(m)
        onWheel: w => root.wheel(w)
    }

    RowLayout {
        id: layout
        anchors.centerIn: parent
        spacing: 8
    }
}
