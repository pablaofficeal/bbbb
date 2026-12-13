import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs
import qs.components
import qs.services

// Индикатор громкости/яркости внизу экрана
PanelWindow {
    id: root
    property string kind: "volume"
    property bool shown: false
    property bool ready: false

    color: "transparent"
    visible: shown || pill.opacity > 0.01
    WlrLayershell.namespace: "quickshell:osd"
    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore
    anchors.bottom: true
    margins.bottom: 70
    implicitWidth: 280
    implicitHeight: 54
    mask: Region {}

    function show(k) {
        if (!ready) return
        kind = k
        shown = true
        hide.restart()
    }

    Timer { interval: 1500; running: true; onTriggered: root.ready = true }
    Timer { id: hide; interval: 1400; onTriggered: root.shown = false }

    Connections { target: Audio.sink?.audio ?? null; function onVolumeChanged() { root.show("volume") } function onMutedChanged() { root.show("volume") } }
    Connections { target: Brightness; function onValueChanged() { root.show("brightness") } }

    readonly property real value: kind === "volume" ? (Audio.muted ? 0 : Audio.volume) : Brightness.value

    Rectangle {
        id: pill
        anchors.fill: parent
        radius: height / 2
        color: Theme.popup
        border.width: 1
        border.color: Theme.line
        opacity: root.shown ? 1 : 0
        scale: root.shown ? 1 : 0.92
        Behavior on opacity { NumberAnimation { duration: 180 } }
        Behavior on scale { NumberAnimation { duration: 220; easing.type: Easing.OutBack } }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 20
            anchors.rightMargin: 20
            spacing: 14
            StyledText {
                text: root.kind === "volume" ? Audio.icon : "󰃠"
                font.pixelSize: 18
                color: root.kind === "volume" ? Theme.accent : Theme.yellow
            }
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 6; radius: 3
                color: Theme.surfaceHi
                Rectangle {
                    height: parent.height; radius: 3
                    width: parent.width * Math.min(1, root.value)
                    color: root.kind === "volume" ? Theme.accent : Theme.yellow
                    Behavior on width { NumberAnimation { duration: 120 } }
                }
            }
            StyledText {
                Layout.preferredWidth: 32
                horizontalAlignment: Text.AlignRight
                text: Math.round(root.value * 100)
                color: Theme.secondary
            }
        }
    }
}
