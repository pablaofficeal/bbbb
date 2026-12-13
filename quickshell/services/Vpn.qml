pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// WireGuard через NetworkManager — тот же скрипт, что был у HyprPanel
Singleton {
    id: root
    readonly property string script: "/home/pabla/.config/hyprpanel/scripts/vpn.sh"
    property bool exists: false
    property bool on: false

    function toggle() {
        Quickshell.execDetached([script, "toggle"])
        on = !on
        recheck.restart()
    }

    Timer { interval: 4000; running: true; repeat: true; triggeredOnStart: true; onTriggered: if (!proc.running) proc.running = true }
    Timer { id: recheck; interval: 2500; onTriggered: proc.running = true }

    Process {
        id: proc
        command: [root.script]
        stdout: StdioCollector {
            onStreamFinished: {
                const t = text.trim()
                root.exists = t !== ""
                try { root.on = t !== "" && JSON.parse(t).alt === "on" } catch (e) { root.on = false }
            }
        }
    }
}
