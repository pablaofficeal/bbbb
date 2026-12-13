import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Widgets
import qs
import qs.components
import qs.services

// Лаунчер приложений вместо wofi
PanelWindow {
    id: root
    readonly property bool shown: Popups.open === "launcher"
    property string query: ""
    property int current: 0

    color: "transparent"
    visible: shown || card.opacity > 0.01
    WlrLayershell.namespace: "quickshell:launcher"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: shown ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors.top: true
    margins.top: 180
    implicitWidth: 600
    implicitHeight: 520

    onShownChanged: if (shown) { query = ""; input.text = ""; current = 0; input.forceActiveFocus() }

    HyprlandFocusGrab {
        windows: [root]
        active: root.shown
        onCleared: if (root.shown) Popups.close()
    }

    // частота запусков — часто используемые выше
    FileView {
        id: usageFile
        path: Quickshell.env("HOME") + "/.cache/quickshell/launcher.json"
        blockLoading: true
        printErrors: false
        JsonAdapter { id: usage; property var counts: ({}) }
    }

    function score(e, q) {
        const name = (e.name || "").toLowerCase()
        if (!q) return 1
        if (name.startsWith(q)) return 100
        if (name.split(/[\s\-_.]+/).some(w => w.startsWith(q))) return 80
        if (name.includes(q)) return 60
        const extra = [e.genericName, e.comment, e.id, ...(e.keywords || [])].join(" ").toLowerCase()
        if (extra.includes(q)) return 30
        let i = 0
        for (const ch of name) if (ch === q[i]) i++
        return i === q.length ? 10 : 0
    }

    readonly property var results: {
        const q = query.trim().toLowerCase()
        const c = usage.counts || {}
        return DesktopEntries.applications.values
            .filter(e => !e.noDisplay)
            .map(e => ({ e, s: score(e, q) + Math.min(20, (c[e.id] || 0)) }))
            .filter(x => x.s > (q ? 0 : -1) && (q === "" || score(x.e, q) > 0))
            .sort((a, b) => b.s - a.s || a.e.name.localeCompare(b.e.name))
            .map(x => x.e)
    }

    function launch(e) {
        if (!e) return
        const c = Object.assign({}, usage.counts || {})
        c[e.id] = (c[e.id] || 0) + 1
        usage.counts = c
        usageFile.writeAdapter()
        Popups.close()
        e.execute()
    }

    Rectangle {
        id: card
        width: parent.width
        height: Math.min(parent.height, col.implicitHeight + 24)
        radius: 20
        color: Theme.popup
        border.width: 1
        border.color: Theme.line
        clip: true

        opacity: root.shown ? 1 : 0
        scale: root.shown ? 1 : 0.96
        Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }

        ColumnLayout {
            id: col
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 10

            // строка поиска
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 48
                radius: 14
                color: Theme.surface
                border.width: 1
                border.color: input.activeFocus ? Theme.accentLine : "transparent"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 16
                    spacing: 12
                    StyledText { text: "󰍉"; color: Theme.accent; font.pixelSize: 18 }
                    TextInput {
                        id: input
                        Layout.fillWidth: true
                        color: Theme.text
                        font.family: Theme.font
                        font.pixelSize: 15
                        font.weight: Font.Medium
                        selectionColor: Theme.accentSoft
                        clip: true
                        focus: true
                        onTextChanged: { root.query = text; root.current = 0 }

                        StyledText {
                            visible: input.text === ""
                            text: "Поиск приложений…"
                            color: Theme.muted
                            font.pixelSize: 15
                            font.weight: Font.Medium
                        }

                        Keys.onPressed: e => {
                            if (e.key === Qt.Key_Escape) { Popups.close(); e.accepted = true }
                            else if (e.key === Qt.Key_Down || (e.key === Qt.Key_Tab && !(e.modifiers & Qt.ShiftModifier))) { root.current = Math.min(root.results.length - 1, root.current + 1); e.accepted = true }
                            else if (e.key === Qt.Key_Up || e.key === Qt.Key_Backtab) { root.current = Math.max(0, root.current - 1); e.accepted = true }
                            else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter) { root.launch(root.results[root.current]); e.accepted = true }
                        }
                    }
                    StyledText {
                        text: root.results.length
                        color: Theme.muted
                        font.pixelSize: 11
                    }
                }
            }

            ListView {
                id: list
                Layout.fillWidth: true
                implicitHeight: Math.min(contentHeight, 410)
                visible: count > 0
                clip: true
                spacing: 2
                model: root.results
                currentIndex: root.current
                boundsBehavior: Flickable.StopAtBounds
                highlightMoveDuration: 140
                highlight: Rectangle { radius: 12; color: Theme.accentSoft
                    Rectangle { width: 3; height: 20; radius: 2; color: Theme.accent; anchors.verticalCenter: parent.verticalCenter; x: 4 }
                }
                onCurrentIndexChanged: positionViewAtIndex(currentIndex, ListView.Contain)

                delegate: Item {
                    id: row
                    required property var modelData
                    required property int index
                    width: list.width
                    height: 52

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 16
                        anchors.rightMargin: 14
                        spacing: 14
                        IconImage {
                            implicitSize: 32
                            source: Quickshell.iconPath(row.modelData.icon, true) || Quickshell.iconPath("application-x-executable")
                        }
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 1
                            StyledText {
                                Layout.fillWidth: true
                                text: row.modelData.name
                                font.pixelSize: 13
                                color: row.index === root.current ? Theme.text : Theme.secondary
                                elide: Text.ElideRight
                            }
                            StyledText {
                                Layout.fillWidth: true
                                visible: text !== ""
                                text: row.modelData.comment || row.modelData.genericName || ""
                                color: Theme.muted
                                font.pixelSize: 11
                                font.weight: Font.Normal
                                elide: Text.ElideRight
                            }
                        }
                        StyledText {
                            visible: row.index === root.current
                            text: "󰌑"
                            color: Theme.accent
                            font.pixelSize: 14
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onEntered: root.current = row.index
                        onClicked: root.launch(row.modelData)
                    }
                }
            }

            StyledText {
                Layout.alignment: Qt.AlignHCenter
                Layout.topMargin: 10
                Layout.bottomMargin: 10
                visible: root.results.length === 0
                text: "Ничего не найдено"
                color: Theme.muted
            }
        }
    }
}
