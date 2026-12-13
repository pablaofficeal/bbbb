import QtQuick
import Quickshell
import qs
import qs.components
import qs.services

Island {
    hoverable: true
    spacing: 12
    onClicked: Quickshell.execDetached(["kitty", "--class", "btop", "-e", "btop"])

    component Stat: Row {
        property string icon
        property string value
        property real level: 0     // 0..1, для окраски
        property color tint: level > 0.9 ? Theme.red : level > 0.7 ? Theme.yellow : Theme.accent
        spacing: 5
        StyledText { text: parent.icon; color: parent.tint; font.pixelSize: 13 }
        StyledText { text: parent.value; color: Theme.secondary }
    }

    Stat { icon: "󰍛"; value: Math.round(Sys.cpu * 100) + "%"; level: Sys.cpu }
    Stat { icon: "󰘚"; value: Math.round(Sys.mem * 100) + "%"; level: Sys.mem }
    Stat { icon: "󰔏"; value: Sys.temp + "°"; level: (Sys.temp - 30) / 60; visible: Sys.temp > 0 }
}
