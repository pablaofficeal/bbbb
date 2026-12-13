import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs
import qs.components

Island {
    id: root
    required property var screen
    padding: 5

    readonly property var monitor: Hyprland.monitorFor(screen)
    readonly property int activeId: monitor?.activeWorkspace?.id ?? 1
    readonly property var list: Hyprland.workspaces.values.filter(w => w.id > 0)
    readonly property int count: Math.max(5, activeId, ...list.map(w => w.id))

    function go(id) { Hyprland.dispatch(`hl.dsp.focus({ workspace = ${id} })`) }
    onWheel: w => Hyprland.dispatch(`hl.dsp.focus({ workspace = "${w.angleDelta.y > 0 ? "e-1" : "e+1"}" })`)

    Item {
        implicitWidth: row.implicitWidth
        implicitHeight: 24

        // бегающий индикатор активного стола
        Rectangle {
            id: indicator
            readonly property Item target: (rep.count, rep.itemAt(root.activeId - 1))
            x: target ? target.x : 0
            width: target ? target.width : 0
            height: parent.height
            radius: 7
            color: Theme.accent
            Behavior on x { NumberAnimation { duration: 320; easing.type: Easing.OutBack; easing.overshoot: 1.1 } }
            Behavior on width { NumberAnimation { duration: 320; easing.type: Easing.OutCubic } }
        }

        Row {
            id: row
            spacing: 2
            Repeater {
                id: rep
                model: root.count
                delegate: Item {
                    id: ws
                    required property int index
                    readonly property int wsId: index + 1
                    readonly property var info: root.list.find(w => w.id === wsId) ?? null
                    readonly property bool isActive: root.activeId === wsId
                    readonly property bool occupied: (info?.toplevels?.values?.length ?? 0) > 0
                    readonly property bool urgent: info?.urgent ?? false

                    width: isActive ? 34 : 24
                    height: 24
                    Behavior on width { NumberAnimation { duration: 320; easing.type: Easing.OutCubic } }

                    Rectangle {
                        anchors.fill: parent
                        radius: 7
                        color: Theme.hover
                        opacity: hover.containsMouse && !ws.isActive ? 1 : 0
                        Behavior on opacity { NumberAnimation { duration: 150 } }
                    }

                    StyledText {
                        anchors.centerIn: parent
                        text: ws.wsId
                        font.pixelSize: 12
                        font.weight: ws.isActive ? Font.Bold : Font.DemiBold
                        color: ws.isActive ? Theme.accentDark
                             : ws.urgent ? Theme.red
                             : ws.occupied ? Theme.text : Theme.muted
                        Behavior on color { ColorAnimation { duration: 200 } }
                    }

                    // точка «есть окна»
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: 2
                        width: 3; height: 3; radius: 2
                        color: Theme.accent
                        visible: ws.occupied && !ws.isActive
                    }

                    MouseArea {
                        id: hover
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.go(ws.wsId)
                    }
                }
            }
        }
    }
}
