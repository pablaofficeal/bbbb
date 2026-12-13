pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root
    property real value: 0
    property int max: 0
    readonly property bool available: max > 0

    function set(v) {
        v = Math.max(0.01, Math.min(1, v))
        value = v
        Quickshell.execDetached(["brightnessctl", "-q", "set", Math.round(v * 100) + "%"])
    }
    function refresh() { cur.reload() }

    Process {
        running: true
        command: ["sh", "-c", "ls -d /sys/class/backlight/* | head -1"]
        stdout: StdioCollector { onStreamFinished: { maxf.path = text.trim() + "/max_brightness"; cur.path = text.trim() + "/brightness" } }
    }

    FileView { id: maxf; onLoaded: { root.max = Number(text()); cur.reload() } }
    FileView { id: cur; onLoaded: { if (root.max) root.value = Number(text()) / root.max } }

    Timer { interval: 3000; running: root.available; repeat: true; onTriggered: cur.reload() }

    // keybind: brightnessctl ... && qs ipc call brightness refresh
    IpcHandler {
        target: "brightness"
        function refresh(): void { cur.reload() }
        function up(): void { root.set(root.value + 0.05) }
        function down(): void { root.set(root.value - 0.05) }
    }
}
