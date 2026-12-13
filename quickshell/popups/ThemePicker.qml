import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Widgets
import qs
import qs.components
import qs.services

// Темы + обои. T / Shift+T — листать темы, стрелки + Enter — обои, R — случайные
PanelWindow {
    id: root
    readonly property bool shown: Popups.open === "themes"

    color: "transparent"
    visible: shown || card.opacity > 0.01
    WlrLayershell.namespace: "quickshell:themes"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: shown ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: 1120
    implicitHeight: 780

    onShownChanged: if (shown) {
        Themes.refresh()
        grid.currentIndex = Math.max(0, Themes.walls.indexOf(Themes.wallpaper))
        grid.positionViewAtIndex(grid.currentIndex, GridView.Center)
        grid.forceActiveFocus()
    }

    HyprlandFocusGrab {
        windows: [root]
        active: root.shown
        onCleared: if (root.shown) Popups.close()
    }

    Rectangle {
        id: card
        anchors.fill: parent
        radius: 22
        color: Theme.popup
        border.width: 1
        border.color: Theme.line
        clip: true

        opacity: root.shown ? 1 : 0
        scale: root.shown ? 1 : 0.97
        Behavior on opacity { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 240; easing.type: Easing.OutCubic } }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 14

            // ── заголовок ──
            RowLayout {
                Layout.fillWidth: true
                spacing: 10
                StyledText { text: "󰸉"; color: Theme.accent; font.pixelSize: 20 }
                StyledText { text: "Темы и обои"; font.pixelSize: 16; font.weight: Font.Bold }
                StyledText {
                    Layout.fillWidth: true
                    text: Theme.themes.length + " тем · " + Themes.walls.length + " обоев" + (Themes.generating ? " · готовлю миниатюры…" : "")
                    color: Theme.muted
                    font.pixelSize: 11
                }
                StyledText { text: "T тема · ←↑↓→ Enter обои · R случайные · Esc"; color: Theme.muted; font.pixelSize: 11 }
                IconButton {
                    icon: "󰃭  Тема дня"
                    iconSize: 12
                    active: Themes.daily
                    iconColor: Theme.secondary
                    onClicked: Themes.setDaily(!Themes.daily)
                }
                IconButton { icon: "󰒝"; iconColor: Theme.secondary; onClicked: Themes.randomWallpaper() }
            }

            // ── темы ──
            Flow {
                Layout.fillWidth: true
                spacing: 6
                Repeater {
                    model: Theme.themes
                    delegate: Rectangle {
                        id: chip
                        required property var modelData
                        readonly property bool active: Theme.current === modelData.name
                        implicitWidth: chipRow.implicitWidth + 24
                        implicitHeight: 30
                        radius: 10
                        color: modelData.bg
                        border.width: active ? 2 : 1
                        border.color: active ? modelData.accent : Theme.line
                        Behavior on border.color { ColorAnimation { duration: 200 } }

                        Row {
                            id: chipRow
                            anchors.centerIn: parent
                            spacing: 8
                            Row {
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: -4
                                Repeater {
                                    model: [chip.modelData.accent, chip.modelData.blue, chip.modelData.yellow, chip.modelData.red]
                                    Rectangle {
                                        required property var modelData
                                        width: 12; height: 12; radius: 6
                                        color: modelData
                                        border.width: 1.5
                                        border.color: chip.modelData.bg
                                    }
                                }
                            }
                            Text {
                                anchors.verticalCenter: parent.verticalCenter
                                text: chip.modelData.name
                                color: chip.modelData.text
                                font.family: Theme.font
                                font.pixelSize: 12
                                font.weight: chip.active ? Font.Bold : Font.Medium
                            }
                        }
                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Themes.setTheme(chip.modelData.name)
                        }
                    }
                }
            }

            // ── обои ──
            GridView {
                id: grid
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                focus: true
                cellWidth: Math.floor(width / 4)
                cellHeight: Math.round(cellWidth * 9 / 16)
                model: Themes.walls
                boundsBehavior: Flickable.StopAtBounds
                highlightFollowsCurrentItem: false
                cacheBuffer: 600

                Keys.onPressed: e => {
                    if (e.key === Qt.Key_Escape) { Popups.close(); e.accepted = true }
                    else if (e.key === Qt.Key_T) { Themes.cycle(e.modifiers & Qt.ShiftModifier ? -1 : 1); e.accepted = true }
                    else if (e.key === Qt.Key_R) { Themes.randomWallpaper(); e.accepted = true }
                    else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter) { Themes.setWallpaper(Themes.walls[currentIndex]); e.accepted = true }
                }

                delegate: Item {
                    id: cell
                    required property string modelData
                    required property int index
                    readonly property bool applied: Themes.wallpaper === modelData
                    readonly property bool selected: grid.currentIndex === index
                    width: grid.cellWidth
                    height: grid.cellHeight

                    ClippingRectangle {
                        anchors.fill: parent
                        anchors.margins: 6
                        radius: 14
                        color: Theme.surface
                        scale: hover.containsMouse ? 1.03 : 1
                        Behavior on scale { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }

                        Image {
                            id: img
                            anchors.fill: parent
                            source: Themes.thumb(cell.modelData)
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                            cache: false
                            opacity: status === Image.Ready ? 1 : 0
                            Behavior on opacity { NumberAnimation { duration: 250 } }
                            Connections {
                                target: Themes
                                function onThumbsVersionChanged() {
                                    if (img.status !== Image.Ready) { img.source = ""; img.source = Themes.thumb(cell.modelData) }
                                }
                            }
                        }
                        StyledText {
                            anchors.centerIn: parent
                            visible: img.status !== Image.Ready
                            text: "󰋩"; font.pixelSize: 22; color: Theme.muted
                        }

                        // отметка «стоит сейчас»
                        Rectangle {
                            visible: cell.applied
                            anchors.right: parent.right; anchors.top: parent.top
                            anchors.margins: 8
                            width: 24; height: 24; radius: 12
                            color: Theme.accent
                            StyledText { anchors.centerIn: parent; text: "󰄬"; color: Theme.accentDark; font.pixelSize: 13 }
                        }
                    }

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 3
                        radius: 16
                        color: "transparent"
                        border.width: 2
                        border.color: cell.applied ? Theme.accent : cell.selected ? Theme.accentLine : "transparent"
                    }

                    MouseArea {
                        id: hover
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: { grid.currentIndex = cell.index; Themes.setWallpaper(cell.modelData) }
                    }
                }
            }
        }
    }
}
