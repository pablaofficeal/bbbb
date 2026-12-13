pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications

Singleton {
    id: root
    property bool dnd: false
    property var toasts: []
    property var times: ({})
    readonly property var history: server.trackedNotifications.values

    function hideToast(n) { toasts = toasts.filter(t => t && t !== n) }
    function clearAll() {
        for (const n of [...history]) n.dismiss()
        toasts = []
    }
    function ago(n) {
        const t = times[n.id]
        if (!t) return ""
        const m = Math.floor((Time.date - t) / 60000)
        if (m < 1) return "сейчас"
        if (m < 60) return m + " мин"
        return Qt.formatDateTime(t, "HH:mm")
    }

    NotificationServer {
        id: server
        keepOnReload: false
        actionsSupported: true
        bodySupported: true
        bodyMarkupSupported: true
        bodyHyperlinksSupported: true
        imageSupported: true
        persistenceSupported: true

        onNotification: n => {
            n.tracked = true
            root.times[n.id] = new Date()
            if (!root.dnd || n.urgency === NotificationUrgency.Critical)
                root.toasts = [n, ...root.toasts.filter(t => t)].slice(0, 5)
        }
    }

    IpcHandler {
        target: "notifs"
        function clear(): void { root.clearAll() }
        function toggleDnd(): void { root.dnd = !root.dnd }
    }
}
