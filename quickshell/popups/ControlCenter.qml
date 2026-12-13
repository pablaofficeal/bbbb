import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Bluetooth
import Quickshell.Services.UPower
import qs
import qs.components
import qs.services

PopupBase {
    id: root
    name: "control"
    boxWidth: 400
    alignRight: true

    property bool keepAwake: false
    IdleInhibitor { window: root; enabled: root.keepAwake }

    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property var btDevices: Bluetooth.devices.values.filter(d => d.connected)
    readonly property var bat: UPower.displayDevice
    readonly property real batPct: { const p = bat?.percentage ?? 0; return p > 1 ? p : p * 100 }

    ColumnLayout {
        width: parent.width
        spacing: 14

        // ── шапка ──
        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            ClippingRectangle {
                implicitWidth: 44; implicitHeight: 44
                radius: 22
                color: Theme.accent
                Image {
                    id: face
                    anchors.fill: parent
                    source: "file:///home/pabla/.cache/quickshell/face.png"
                    fillMode: Image.PreserveAspectCrop
                    sourceSize: Qt.size(96, 96)
                }
                StyledText {
                    anchors.centerIn: parent
                    visible: face.status !== Image.Ready
                    text: "P"; color: Theme.accentDark; font.pixelSize: 18; font.weight: Font.Bold
                }
            }
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 1
                StyledText { text: "pabla"; font.pixelSize: 14; font.weight: Font.Bold }
                StyledText { text: "в сети " + Sys.uptime; color: Theme.muted; font.pixelSize: 11; font.weight: Font.Medium }
            }
            PowerButton { icon: "󰌾"; cmd: ["hyprlock"]; confirm: false }
            PowerButton { icon: "󰤄"; cmd: ["systemctl", "suspend"]; confirm: false }
            PowerButton { icon: "󰜉"; cmd: ["systemctl", "reboot"] }
            PowerButton { icon: "⏻"; cmd: ["systemctl", "poweroff"] }
        }

        // ── слайдеры ──
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 8
            StyledSlider {
                Layout.fillWidth: true
                icon: Audio.icon
                value: Audio.volume
                dimmed: Audio.muted
                onMoved: v => Audio.setVolume(v)
                onIconClicked: Audio.toggleMute()
            }
            StyledSlider {
                Layout.fillWidth: true
                visible: Audio.source !== null
                icon: Audio.micMuted ? "󰍭" : "󰍬"
                value: Audio.micVolume
                dimmed: Audio.micMuted
                accent: Theme.blue
                onMoved: v => Audio.setMic(v)
                onIconClicked: Audio.toggleMic()
            }
            StyledSlider {
                Layout.fillWidth: true
                visible: Brightness.available
                icon: "󰃠"
                value: Brightness.value
                accent: Theme.yellow
                onMoved: v => Brightness.set(v)
            }
        }

        // ── плитки ──
        GridLayout {
            Layout.fillWidth: true
            columns: 2
            columnSpacing: 8
            rowSpacing: 8

            Tile {
                Layout.fillWidth: true
                icon: Net.icon
                title: "Wi‑Fi"
                subtitle: Net.ethernet ? "Ethernet" : Net.ssid !== "" ? Net.ssid : Net.wifiEnabled ? "Не подключено" : "Выключен"
                active: Net.wifiEnabled
                onClicked: Net.toggleWifi()
                onRightClicked: { Popups.close(); Quickshell.execDetached(["nm-connection-editor"]) }
            }
            Tile {
                Layout.fillWidth: true
                icon: root.adapter?.enabled ? "󰂯" : "󰂲"
                title: "Bluetooth"
                subtitle: !root.adapter ? "Нет адаптера"
                    : !root.adapter.enabled ? "Выключен"
                    : root.btDevices.length > 0 ? root.btDevices.map(d => d.name).join(", ") : "Включён"
                active: root.adapter?.enabled ?? false
                onClicked: if (root.adapter) root.adapter.enabled = !root.adapter.enabled
            }
            Tile {
                Layout.fillWidth: true
                icon: Notifs.dnd ? "󰂛" : "󰂚"
                title: "Не беспокоить"
                subtitle: Notifs.dnd ? "Включено" : "Выключено"
                active: Notifs.dnd
                onClicked: Notifs.dnd = !Notifs.dnd
            }
            Tile {
                Layout.fillWidth: true
                icon: root.keepAwake ? "󰅶" : "󰾪"
                title: "Не засыпать"
                subtitle: root.keepAwake ? "Включено" : "Выключено"
                active: root.keepAwake
                onClicked: root.keepAwake = !root.keepAwake
            }
        }

        // ── батарея ──
        RowLayout {
            Layout.fillWidth: true
            visible: root.bat?.isLaptopBattery ?? false
            spacing: 10
            StyledText {
                text: root.bat?.state === UPowerDeviceState.Charging ? "󰂄" : "󰁹"
                color: root.batPct < 20 ? Theme.red : Theme.accent
                font.pixelSize: 16
            }
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 6; radius: 3
                color: Theme.surfaceHi
                Rectangle {
                    width: parent.width * root.batPct / 100; height: parent.height; radius: 3
                    color: root.batPct < 20 ? Theme.red : root.batPct < 35 ? Theme.yellow : Theme.accent
                }
            }
            StyledText {
                text: {
                    const b = root.bat
                    if (!b) return ""
                    let s = Math.round(root.batPct) + "%"
                    if (b.state === UPowerDeviceState.FullyCharged || (!UPower.onBattery && root.batPct >= 99)) return s + " · заряжено"
                    const charging = b.state === UPowerDeviceState.Charging
                    const secs = charging ? b.timeToFull : b.timeToEmpty
                    if (secs > 0 && secs < 86400) s += " · " + (charging ? "до полной " : "осталось ") + Math.floor(secs / 3600) + " ч " + Math.floor(secs % 3600 / 60) + " мин"
                    return s
                }
                color: Theme.secondary
                font.pixelSize: 11
            }
        }

        Rectangle { Layout.fillWidth: true; implicitHeight: 1; color: Theme.line }

        // ── уведомления ──
        RowLayout {
            Layout.fillWidth: true
            StyledText { text: "Уведомления"; font.pixelSize: 13; font.weight: Font.Bold }
            Rectangle {
                visible: Notifs.history.length > 0
                implicitWidth: cnt.implicitWidth + 12; implicitHeight: 18; radius: 9
                color: Theme.accentSoft
                StyledText { id: cnt; anchors.centerIn: parent; text: Notifs.history.length; color: Theme.accent; font.pixelSize: 10 }
            }
            Item { Layout.fillWidth: true }
            IconButton {
                visible: Notifs.history.length > 0
                icon: "󰎟  Очистить"
                iconSize: 11
                iconColor: Theme.muted
                onClicked: Notifs.clearAll()
            }
        }

        ListView {
            Layout.fillWidth: true
            implicitHeight: Math.min(contentHeight, 340)
            visible: Notifs.history.length > 0
            clip: true
            spacing: 8
            model: [...Notifs.history].reverse()
            boundsBehavior: Flickable.StopAtBounds
            delegate: NotifCard {
                required property var modelData
                width: ListView.view.width
                notif: modelData
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.topMargin: 6
            Layout.bottomMargin: 6
            visible: Notifs.history.length === 0
            spacing: 4
            StyledText { Layout.alignment: Qt.AlignHCenter; text: "󰂚"; font.pixelSize: 26; color: Theme.muted }
            StyledText { Layout.alignment: Qt.AlignHCenter; text: "Всё тихо"; color: Theme.muted; font.weight: Font.Medium }
        }
    }
}
