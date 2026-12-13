import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import qs
import qs.components

Island {
    id: root
    required property var bar
    // nm-applet скрыт, как было в HyprPanel (сеть есть в индикаторах)
    readonly property var items: SystemTray.items.values.filter(i => !/nm-applet/i.test(i.id))
    visible: items.length > 0
    padding: 8
    spacing: 2

    Repeater {
        model: root.items
        delegate: Rectangle {
            id: item
            required property SystemTrayItem modelData
            implicitWidth: 26; implicitHeight: 26
            radius: 8
            color: area.containsMouse ? Theme.hover : "transparent"

            IconImage {
                anchors.centerIn: parent
                implicitSize: 16
                source: item.modelData.icon
            }

            MouseArea {
                id: area
                anchors.fill: parent
                hoverEnabled: true
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                cursorShape: Qt.PointingHandCursor
                onClicked: m => {
                    const t = item.modelData
                    if (m.button === Qt.MiddleButton) t.secondaryActivate()
                    else if (m.button === Qt.RightButton || t.onlyMenu) {
                        if (t.hasMenu) {
                            const p = item.mapToItem(null, 0, item.height + 10)
                            t.display(root.bar, p.x, p.y)
                        }
                    } else t.activate()
                }
                onWheel: w => item.modelData.scroll(w.angleDelta.y, false)
            }
        }
    }
}
