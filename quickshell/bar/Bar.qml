import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs
import qs.components
import qs.services

PanelWindow {
    id: bar
    required property var modelData
    screen: modelData

    anchors { top: true; left: true; right: true }
    implicitHeight: Theme.barHeight
    color: "transparent"
    WlrLayershell.namespace: "quickshell:bar"
    WlrLayershell.layer: WlrLayer.Top

    Component.onCompleted: Popups.bars = [...Popups.bars, bar]
    Component.onDestruction: Popups.bars = Popups.bars.filter(b => b !== bar)

    // цельная подложка на всю ширину
    Rectangle {
        anchors.fill: parent
        color: Theme.bar
        Rectangle {
            anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom
            height: 1
            color: Theme.line
        }
    }

    Item {
        anchors.fill: parent
        anchors.leftMargin: 6
        anchors.rightMargin: 6

        RowLayout {
            anchors.left: parent.left
            height: parent.height
            spacing: Theme.gap

            // кнопка дашборда (как в HyprPanel)
            Island {
                hoverable: true
                padding: 9
                color: Popups.open === "dashboard" ? Theme.accentSoft : hovered ? Theme.hover : "transparent"
                onClicked: Popups.toggle("dashboard")
                StyledText { text: "󰣇"; color: Theme.accent; font.pixelSize: 17 }
            }
            Separator {}
            Workspaces { screen: bar.modelData }
            Separator { visible: win.visible }
            ActiveWindow { id: win }
        }

        RowLayout {
            anchors.horizontalCenter: parent.horizontalCenter
            height: parent.height
            spacing: Theme.gap
            MediaPill { id: media }
            Separator { visible: media.visible }
            ClockPill {}
        }

        RowLayout {
            anchors.right: parent.right
            height: parent.height
            spacing: Theme.gap

            Stats {}
            Separator { visible: tray.visible }
            Tray { id: tray; bar: bar }
            Separator {}
            Controls {}
            Island {
                hoverable: true
                padding: 9
                color: Popups.open === "power" ? Theme.a(Theme.red, 0.14) : hovered ? Theme.hover : "transparent"
                onClicked: m => m.button === Qt.RightButton ? Quickshell.execDetached(["wlogout"]) : Popups.toggle("power")
                StyledText { text: "⏻"; color: Theme.red; font.pixelSize: 14 }
            }
        }
    }
}
