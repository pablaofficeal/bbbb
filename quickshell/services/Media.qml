pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Mpris

Singleton {
    id: root
    property var _last: null
    readonly property var players: Mpris.players.values.filter(p => p.trackTitle !== "")
    // играющий плеер, иначе последний игравший, иначе первый
    readonly property var active: players.find(p => p.isPlaying)
        ?? (players.includes(_last) ? _last : null)
        ?? players[0] ?? null
    onActiveChanged: if (active?.isPlaying) _last = active

    function fmt(sec) {
        if (!isFinite(sec) || sec < 0) return "0:00"
        sec = Math.floor(sec)
        return Math.floor(sec / 60) + ":" + String(sec % 60).padStart(2, "0")
    }

    // position у MPRIS не обновляется сам
    Timer {
        interval: 1000; repeat: true
        running: root.active?.isPlaying ?? false
        onTriggered: root.active.positionChanged()
    }
}
