pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Состояние сети через nmcli
Singleton {
    id: root
    property bool wifiEnabled: true
    property string ssid: ""
    property int signal: 0
    property bool ethernet: false
    readonly property bool connected: ssid !== "" || ethernet
    readonly property string icon: ethernet ? "󰈀"
        : ssid === "" ? (wifiEnabled ? "󰤯" : "󰤮")
        : ["󰤟", "󰤢", "󰤥", "󰤨"][Math.min(3, Math.floor(signal / 25))]

    function refresh() { if (!proc.running) proc.running = true }
    function toggleWifi() {
        Quickshell.execDetached(["nmcli", "radio", "wifi", wifiEnabled ? "off" : "on"])
        wifiEnabled = !wifiEnabled
        delay.restart()
    }

    Timer { interval: 5000; running: true; repeat: true; triggeredOnStart: true; onTriggered: root.refresh() }
    Timer { id: delay; interval: 1500; onTriggered: root.refresh() }

    Process {
        id: proc
        command: ["sh", "-c", "nmcli -t radio wifi; nmcli -t -f ACTIVE,SIGNAL,SSID dev wifi list --rescan no | grep '^yes' | head -1; nmcli -t -f TYPE,STATE dev | grep -c '^ethernet:connected'"]
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n")
                root.wifiEnabled = lines[0] === "enabled"
                const w = lines.find(l => l.startsWith("yes:"))
                if (w) {
                    const parts = w.split(":")
                    root.signal = Number(parts[1])
                    root.ssid = parts.slice(2).join(":").replace(/\\:/g, ":")
                } else {
                    root.ssid = ""
                    root.signal = 0
                }
                root.ethernet = Number(lines[lines.length - 1]) > 0
            }
        }
    }
}
