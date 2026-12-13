pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

Singleton {
    id: root
    property string layout: ""
    property string keyboard: ""
    readonly property string short: {
        const l = layout.toLowerCase()
        if (l.startsWith("english")) return "EN"
        if (l.startsWith("russian")) return "RU"
        if (l.startsWith("ukrain")) return "UA"
        return layout.slice(0, 2).toUpperCase()
    }

    function next() { Quickshell.execDetached(["hyprctl", "switchxkblayout", root.keyboard || "all", "next"]) }

    Process {
        running: true
        command: ["sh", "-c", "hyprctl devices -j | jq -r '.keyboards[] | select(.main) | .name, .active_keymap'"]
        stdout: StdioCollector {
            onStreamFinished: {
                const l = text.trim().split("\n")
                root.keyboard = l[0] || ""
                root.layout = l[1] || ""
            }
        }
    }

    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name === "activelayout") {
                const d = event.data
                root.layout = d.slice(d.lastIndexOf(",") + 1)
            }
        }
    }
}
