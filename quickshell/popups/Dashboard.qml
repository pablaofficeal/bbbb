import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import qs
import qs.components
import qs.services

// Дашборд под кнопкой Arch — замена HyprPanel dashboard
PopupBase {
    id: root
    name: "dashboard"
    boxWidth: 380
    alignLeft: true

    function run(cmd) { Popups.close(); Quickshell.execDetached(["sh", "-c", cmd]) }

    // ярлык: иконка приложения из .desktop либо глиф
    component Shortcut: Rectangle {
        id: sc
        property string label
        property string appId: ""
        property string glyph: ""
        property string cmd
        readonly property var entry: appId ? (DesktopEntries.applications.values.length, DesktopEntries.byId(appId)) : null

        Layout.fillWidth: true
        implicitHeight: 76
        radius: 14
        color: area.containsMouse ? Theme.surfaceHi : Theme.surface
        Behavior on color { ColorAnimation { duration: 150 } }

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 6
            Item {
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: 30; implicitHeight: 30
                scale: area.containsMouse ? 1.12 : 1
                Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutBack } }
                IconImage {
                    anchors.fill: parent
                    visible: !!sc.entry
                    source: sc.entry ? Quickshell.iconPath(sc.entry.icon, true) : ""
                }
                StyledText {
                    anchors.centerIn: parent
                    visible: !sc.entry
                    text: sc.glyph
                    font.pixelSize: 24
                    color: Theme.accent
                }
            }
            StyledText {
                Layout.alignment: Qt.AlignHCenter
                text: sc.label
                font.pixelSize: 10
                font.weight: Font.Medium
                color: Theme.secondary
            }
        }
        MouseArea {
            id: area
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: root.run(sc.cmd)
        }
    }

    component Meter: ColumnLayout {
        property string icon
        property string label
        property string value
        property real level
        Layout.fillWidth: true
        spacing: 5
        RowLayout {
            Layout.fillWidth: true
            StyledText { text: parent.parent.icon; color: Theme.accent; font.pixelSize: 13 }
            StyledText { text: parent.parent.label; color: Theme.secondary; font.weight: Font.Medium; Layout.fillWidth: true }
            StyledText { text: parent.parent.value; color: Theme.muted; font.pixelSize: 11 }
        }
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 6; radius: 3
            color: Theme.surfaceHi
            Rectangle {
                height: parent.height; radius: 3
                width: parent.width * Math.min(1, Math.max(0, parent.parent.level))
                color: parent.parent.level > 0.9 ? Theme.red : parent.parent.level > 0.7 ? Theme.yellow : Theme.accent
                Behavior on width { NumberAnimation { duration: 400; easing.type: Easing.OutCubic } }
            }
        }
    }

    ColumnLayout {
        width: parent.width
        spacing: 14

        // ── профиль + питание ──
        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            ClippingRectangle {
                implicitWidth: 52; implicitHeight: 52
                radius: 26
                color: Theme.accent
                Image {
                    id: face
                    anchors.fill: parent
                    source: "file:///home/pabla/.cache/quickshell/face.png"
                    fillMode: Image.PreserveAspectCrop
                    sourceSize: Qt.size(128, 128)
                }
                StyledText {
                    anchors.centerIn: parent
                    visible: face.status !== Image.Ready
                    text: "P"; color: Theme.accentDark; font.pixelSize: 20; font.weight: Font.Bold
                }
            }
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 1
                StyledText { text: "pabla"; font.pixelSize: 15; font.weight: Font.Bold }
                StyledText { text: "в сети " + Sys.uptime; color: Theme.muted; font.pixelSize: 11; font.weight: Font.Medium }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 6
            PowerButton { Layout.fillWidth: true; icon: "󰌾"; cmd: ["hyprlock"]; confirm: false }
            PowerButton { Layout.fillWidth: true; icon: "󰍃"; cmd: ["hyprctl", "dispatch", "hl.dsp.exit()"] }
            PowerButton { Layout.fillWidth: true; icon: "󰤄"; cmd: ["systemctl", "suspend"]; confirm: false }
            PowerButton { Layout.fillWidth: true; icon: "󰜉"; cmd: ["systemctl", "reboot"] }
            PowerButton { Layout.fillWidth: true; icon: "⏻"; cmd: ["systemctl", "poweroff"]; iconColor: Theme.red }
        }

        Rectangle { Layout.fillWidth: true; implicitHeight: 1; color: Theme.line }

        // ── ярлыки ──
        GridLayout {
            Layout.fillWidth: true
            columns: 4
            columnSpacing: 8
            rowSpacing: 8
            Shortcut { label: "Brave";    appId: "brave-browser";       cmd: "brave" }
            Shortcut { label: "Telegram"; appId: "org.telegram.desktop"; cmd: "Telegram" }
            Shortcut { label: "Discord";  appId: "discord";             cmd: "discord" }
            Shortcut { label: "Терминал"; appId: "kitty";               cmd: "kitty" }
            Shortcut { label: "Yazi";     glyph: "󰇥";                   cmd: "kitty --class yazi -e yazi" }
            Shortcut { label: "Скриншот"; glyph: "󰹑";                   cmd: "sleep 0.3 && hyprshot -m region" }
            Shortcut { label: "Обои";     glyph: "󰸉";                   cmd: "qs ipc call popup toggle themes" }
            Shortcut { label: "Поиск";    glyph: "󰍉";                   cmd: "qs ipc call popup toggle launcher" }
        }

        Rectangle { Layout.fillWidth: true; implicitHeight: 1; color: Theme.line }

        // ── мониторинг ──
        Meter { icon: "󰍛"; label: "Процессор"; value: Math.round(Sys.cpu * 100) + "%" + (Sys.temp ? " · " + Sys.temp + "°" : ""); level: Sys.cpu }
        Meter { icon: "󰘚"; label: "Память"; value: Sys.memUsed.toFixed(1) + " / " + Sys.memTotal.toFixed(1) + " ГБ"; level: Sys.mem }
        Meter { icon: "󰋊"; label: "Диск /"; value: Math.round(Sys.diskUsed) + " / " + Math.round(Sys.diskTotal) + " ГБ"; level: Sys.disk }
    }
}
