pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// CPU / RAM / температура из /proc и /sys
Singleton {
    id: root
    property real cpu: 0
    property real mem: 0
    property real memUsed: 0
    property real memTotal: 0
    property int temp: 0
    property string uptime: ""
    property var _last: null
    property string _tempPath: ""

    Timer {
        interval: 2000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: { stat.reload(); meminfo.reload(); if (root._tempPath) tempFile.reload(); upt.reload() }
    }

    FileView {
        id: stat
        path: "/proc/stat"
        onLoaded: {
            const p = text().split("\n")[0].trim().split(/\s+/).slice(1).map(Number)
            const idle = p[3] + (p[4] || 0)
            const total = p.reduce((a, b) => a + b, 0)
            if (root._last) {
                const dt = total - root._last.total
                if (dt > 0) root.cpu = 1 - (idle - root._last.idle) / dt
            }
            root._last = { idle, total }
        }
    }

    FileView {
        id: meminfo
        path: "/proc/meminfo"
        onLoaded: {
            const get = k => Number((text().match(new RegExp("^" + k + ":\\s+(\\d+)", "m")) || [0, 0])[1])
            const total = get("MemTotal"), avail = get("MemAvailable")
            root.memTotal = total / 1048576
            root.memUsed = (total - avail) / 1048576
            root.mem = total ? (total - avail) / total : 0
        }
    }

    FileView {
        id: tempFile
        path: root._tempPath
        onLoaded: root.temp = Math.round(Number(text()) / 1000)
    }

    FileView {
        id: upt
        path: "/proc/uptime"
        onLoaded: {
            const s = Math.floor(Number(text().split(" ")[0]))
            const d = Math.floor(s / 86400), h = Math.floor(s % 86400 / 3600), m = Math.floor(s % 3600 / 60)
            root.uptime = (d ? d + " д " : "") + (h ? h + " ч " : "") + m + " мин"
        }
    }

    property real disk: 0
    property real diskUsed: 0
    property real diskTotal: 0
    Timer { interval: 30000; running: true; repeat: true; triggeredOnStart: true; onTriggered: df.running = true }
    Process {
        id: df
        command: ["df", "-B1", "--output=used,size", "/"]
        stdout: StdioCollector {
            onStreamFinished: {
                const p = text.trim().split("\n")[1].trim().split(/\s+/).map(Number)
                root.diskUsed = p[0] / 1073741824
                root.diskTotal = p[1] / 1073741824
                root.disk = p[1] ? p[0] / p[1] : 0
            }
        }
    }

    // ищем coretemp (номер hwmon меняется между загрузками)
    Process {
        running: true
        command: ["sh", "-c", "for h in /sys/class/hwmon/hwmon*; do n=$(cat $h/name); case $n in coretemp|k10temp|zenpower) echo $h/temp1_input; exit;; esac; done"]
        stdout: StdioCollector { onStreamFinished: root._tempPath = text.trim() }
    }
}
