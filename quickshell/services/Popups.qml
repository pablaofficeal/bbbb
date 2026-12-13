pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Какой попап открыт сейчас ("" — никакой)
Singleton {
    id: root
    property string open: ""
    property var bars: []

    function toggle(name) { open = open === name ? "" : name }
    function close() { open = "" }

    IpcHandler {
        target: "popup"
        function toggle(name: string): void { root.toggle(name) }
        function close(): void { root.close() }
    }
}
