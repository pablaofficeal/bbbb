pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import qs

// Темы и обои: применение, запоминание, миниатюры
Singleton {
    id: root
    readonly property string home: Quickshell.env("HOME")
    readonly property string wallDir: home + "/Pictures/shits"
    readonly property string thumbDir: home + "/.cache/quickshell/thumbs"
    property var walls: []          // полные пути, новые сверху
    property int thumbsVersion: 0   // растёт по мере генерации миниатюр
    readonly property bool generating: thumbsProc.running

    readonly property string wallpaper: state.wallpaper
    readonly property bool daily: state.daily

    // «Тема дня»: каждый день следующая тема по кругу
    function todayTheme() {
        const d = new Date()
        const day = Math.floor((d.getTime() - d.getTimezoneOffset() * 60000) / 86400000)
        return names[day % names.length]
    }
    function checkDaily() {
        if (!state.daily) return
        const today = new Date().toDateString()
        if (state.dailyDate === today) return
        state.dailyDate = today
        setTheme(todayTheme())
    }
    function setDaily(on) {
        state.daily = on
        state.dailyDate = ""
        stateFile.writeAdapter()
        checkDaily()
    }
    Timer { interval: 60000; running: true; repeat: true; onTriggered: root.checkDaily() }
    readonly property var names: Theme.themes.map(t => t.name)

    function thumb(path) { return "file://" + thumbDir + "/" + Qt.md5(path) + ".jpg" }

    // ── обои ──
    function setWallpaper(path) {
        if (!path) return
        state.wallpaper = path
        const pt = Object.assign({}, state.perTheme || {})
        pt[Theme.current] = path
        state.perTheme = pt
        stateFile.writeAdapter()
        Quickshell.execDetached(["sh", "-c",
            'for i in $(seq 50); do swww query >/dev/null 2>&1 && break; sleep 0.2; done; ' +
            'swww img "$1" --transition-type grow --transition-pos 0.5,0.5 --transition-duration 1.2 --transition-fps 60',
            "sh", path])
    }
    function randomWallpaper() { if (walls.length) setWallpaper(walls[Math.floor(Math.random() * walls.length)]) }

    // ── темы ──
    function setTheme(name) {
        const t = Theme.themes.find(x => x.name === name)
        if (!t) return
        Theme.current = name
        state.theme = name
        stateFile.writeAdapter()
        applyHypr(t)
        applyKitty(t)
        const w = (state.perTheme || {})[name]
        if (w && w !== state.wallpaper) setWallpaper(w)
    }
    function cycle(step) {
        const i = names.indexOf(Theme.current)
        setTheme(names[(i + step + names.length) % names.length])
    }

    function hex(c, a) { return "rgba(" + c.slice(1) + a + ")" }
    function applyHypr(t) {
        const lua = 'hl.config({ general = { col = { active_border = "' + hex(t.accent, "ee") + '", inactive_border = "' + hex(t.bg, "ff") + '" } } })'
        hyprFile.setText("-- сгенерировано Quickshell (тема " + t.name + ")\n" + lua + "\n")
        Quickshell.execDetached(["hyprctl", "eval", lua])
    }
    function applyKitty(t) {
        const k = t.term
        let s = "# сгенерировано Quickshell (тема " + t.name + ")\n"
        s += "foreground " + k.fg + "\nbackground " + k.bg + "\n"
        s += "selection_foreground " + k.fg + "\nselection_background " + k.sel + "\n"
        s += "cursor " + k.cursor + "\ncursor_text_color " + k.bg + "\nurl_color " + t.blue + "\n"
        s += "active_tab_foreground " + t.on + "\nactive_tab_background " + t.accent + "\n"
        s += "inactive_tab_foreground " + t.muted + "\ninactive_tab_background " + k.bg + "\n"
        s += "active_border_color " + t.accent + "\n"
        k.c.forEach((c, i) => s += "color" + i + " " + c + "\n")
        kittyFile.setText(s)
        Quickshell.execDetached(["pkill", "-USR1", "-x", "kitty"])
    }

    FileView { id: hyprFile; path: root.home + "/.config/hypr/theme.lua"; printErrors: false }
    FileView { id: kittyFile; path: root.home + "/.config/kitty/current-theme.conf"; printErrors: false }

    FileView {
        id: stateFile
        path: root.home + "/.local/state/quickshell/theme.json"
        blockLoading: true
        printErrors: false
        JsonAdapter {
            id: state
            property string theme: "Emerald"
            property string wallpaper: ""
            property var perTheme: ({})
            property bool daily: false
            property string dailyDate: ""
        }
    }

    Component.onCompleted: {
        Theme.current = state.theme || "Emerald"
        if (state.wallpaper) setWallpaper(state.wallpaper)
        refresh()
        checkDaily()
    }

    function refresh() {
        listProc.running = true
    }

    Process {
        id: listProc
        command: ["sh", "-c", "mkdir -p \"$2\"; find \"$1\" -maxdepth 1 -type f \\( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \\) -printf '%T@\\t%p\\n' | sort -rn | cut -f2-",
                  "sh", root.wallDir, root.home + "/.local/state/quickshell"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.walls = text.split("\n").filter(l => l !== "")
                thumbsProc.running = true
            }
        }
    }

    Process {
        id: thumbsProc
        command: [Quickshell.shellDir + "/scripts/thumbs.sh", root.wallDir, root.thumbDir]
        onRunningChanged: if (!running) root.thumbsVersion++
    }
    Timer { interval: 2500; repeat: true; running: thumbsProc.running; onTriggered: root.thumbsVersion++ }

    IpcHandler {
        target: "theme"
        function set(name: string): void { root.setTheme(name) }
        function next(): void { root.cycle(1) }
        function prev(): void { root.cycle(-1) }
        function wallpaper(path: string): void { root.setWallpaper(path) }
        function random(): void { root.randomWallpaper() }
        function daily(on: bool): void { root.setDaily(on) }
    }
}
