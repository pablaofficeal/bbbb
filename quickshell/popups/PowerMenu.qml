import QtQuick
import QtQuick.Layouts
import Quickshell
import qs
import qs.components
import qs.services

// Меню питания под кнопкой ⏻ (как было в HyprPanel)
PopupBase {
    id: root
    name: "power"
    boxWidth: 250
    padding: 10
    alignRight: true

    property string armed: ""
    onShownChanged: armed = ""
    Timer { id: disarm; interval: 3000; onTriggered: root.armed = "" }

    readonly property var items: [
        { id: "lock",     icon: "󰌾", label: "Заблокировать", color: Theme.blue,   cmd: ["hyprlock"], confirm: false },
        { id: "suspend",  icon: "󰤄", label: "Сон",           color: Theme.accent, cmd: ["systemctl", "suspend"], confirm: false },
        { id: "logout",   icon: "󰍃", label: "Выйти",         color: Theme.yellow, cmd: ["hyprctl", "dispatch", "hl.dsp.exit()"], confirm: true },
        { id: "reboot",   icon: "󰜉", label: "Перезагрузить", color: Theme.yellow, cmd: ["systemctl", "reboot"], confirm: true },
        { id: "shutdown", icon: "⏻", label: "Выключить",     color: Theme.red,    cmd: ["systemctl", "poweroff"], confirm: true }
    ]

    ColumnLayout {
        width: parent.width
        spacing: 4

        Repeater {
            model: root.items
            delegate: Rectangle {
                id: it
                required property var modelData
                readonly property bool armed: root.armed === modelData.id
                Layout.fillWidth: true
                implicitHeight: 46
                radius: 12
                color: armed ? Theme.a(Theme.red, 0.16) : area.containsMouse ? Theme.surfaceHi : "transparent"
                Behavior on color { ColorAnimation { duration: 150 } }

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 7
                    anchors.rightMargin: 12
                    spacing: 12
                    Rectangle {
                        implicitWidth: 32; implicitHeight: 32
                        radius: 10
                        color: it.armed ? Theme.red : Theme.surfaceHi
                        Behavior on color { ColorAnimation { duration: 150 } }
                        StyledText {
                            anchors.centerIn: parent
                            text: it.modelData.icon
                            font.pixelSize: 15
                            color: it.armed ? Theme.accentDark : it.modelData.color
                        }
                    }
                    StyledText {
                        Layout.fillWidth: true
                        text: it.armed ? "Нажми ещё раз" : it.modelData.label
                        color: it.armed ? Theme.red : Theme.text
                        font.weight: Font.Medium
                    }
                }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (it.modelData.confirm && !it.armed) { root.armed = it.modelData.id; disarm.restart(); return }
                        Popups.close()
                        Quickshell.execDetached(it.modelData.cmd)
                    }
                }
            }
        }
    }
}
