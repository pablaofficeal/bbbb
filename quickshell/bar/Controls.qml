import QtQuick
import Quickshell.Bluetooth
import Quickshell.Services.UPower
import qs
import qs.components
import qs.services

// Индикаторы справа; клик — центр управления, колесо — громкость
Island {
    id: root
    hoverable: true
    padding: 14
    spacing: 12
    onClicked: m => {
        if (m.button === Qt.MiddleButton) Audio.toggleMute()
        else Popups.toggle("control")
    }
    onWheel: w => Audio.setVolume(Audio.volume + (w.angleDelta.y > 0 ? 0.05 : -0.05))

    readonly property var bat: UPower.displayDevice
    readonly property bool hasBat: bat?.isLaptopBattery ?? false
    readonly property real batPct: { const p = bat?.percentage ?? 0; return p > 1 ? p : p * 100 }
    readonly property bool charging: bat?.state === UPowerDeviceState.Charging || bat?.state === UPowerDeviceState.FullyCharged
    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property int btConnected: Bluetooth.devices.values.filter(d => d.connected).length

    StyledText {
        text: Keyboard.short
        color: Theme.secondary
        font.weight: Font.Bold
        font.pixelSize: 11
        MouseArea { anchors.fill: parent; anchors.margins: -4; cursorShape: Qt.PointingHandCursor; onClicked: Keyboard.next() }
    }

    StyledText {
        text: Notifs.dnd ? "󰂛" : "󰂚"
        color: Notifs.dnd ? Theme.muted : Theme.text
        font.pixelSize: 14
        visible: Notifs.dnd || Notifs.history.length > 0
        Rectangle {
            visible: !Notifs.dnd && Notifs.history.length > 0
            width: 6; height: 6; radius: 3
            color: Theme.accent
            anchors.right: parent.right; anchors.top: parent.top
            anchors.topMargin: 1
        }
    }

    StyledText {
        visible: Vpn.exists
        text: Vpn.on ? "󰦝" : "󰦞"
        color: Vpn.on ? Theme.accent : Theme.muted
        font.pixelSize: 14
        MouseArea { anchors.fill: parent; anchors.margins: -4; cursorShape: Qt.PointingHandCursor; onClicked: Vpn.toggle() }
    }

    StyledText { text: Net.icon; font.pixelSize: 15; color: Net.connected ? Theme.text : Theme.muted }

    StyledText {
        visible: root.adapter !== null
        text: !root.adapter?.enabled ? "󰂲" : root.btConnected > 0 ? "󰂱" : "󰂯"
        color: root.btConnected > 0 ? Theme.accent : root.adapter?.enabled ? Theme.text : Theme.muted
        font.pixelSize: 14
    }

    Row {
        spacing: 5
        StyledText { text: Audio.icon; font.pixelSize: 15; color: Audio.muted ? Theme.muted : Theme.text }
        StyledText { text: Math.round(Audio.volume * 100) + "%"; color: Theme.secondary; visible: !Audio.muted }
    }

    Row {
        visible: root.hasBat
        spacing: 5
        StyledText {
            font.pixelSize: 15
            text: root.charging ? "󰂄" : ["󰂎", "󰁺", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"][Math.round(root.batPct / 10)]
            color: root.charging ? Theme.accent : root.batPct < 15 ? Theme.red : root.batPct < 30 ? Theme.yellow : Theme.accent
        }
        StyledText { text: Math.round(root.batPct) + "%"; color: Theme.secondary }
    }
}
