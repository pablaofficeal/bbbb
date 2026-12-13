import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs
import qs.components
import qs.services

Island {
    id: root
    readonly property var player: Media.active
    visible: player !== null
    hoverable: true
    padding: 6
    spacing: 9

    onClicked: m => {
        if (m.button === Qt.RightButton) player.togglePlaying()
        else if (m.button === Qt.MiddleButton) player.next()
        else Popups.toggle("media")
    }

    // вращающаяся обложка-«пластинка»
    ClippingRectangle {
        implicitWidth: 26; implicitHeight: 26
        radius: 13
        color: Theme.surfaceHi

        Image {
            id: art
            anchors.fill: parent
            source: root.player?.trackArtUrl ?? ""
            fillMode: Image.PreserveAspectCrop
            sourceSize: Qt.size(64, 64)
            asynchronous: true
            RotationAnimation on rotation {
                from: 0; to: 360; duration: 9000
                loops: Animation.Infinite
                running: true
                paused: !(root.player?.isPlaying ?? false)
            }
        }
        StyledText {
            anchors.centerIn: parent
            visible: art.status !== Image.Ready
            text: "󰎆"
            color: Theme.accent
            font.pixelSize: 13
        }
    }

    StyledText {
        Layout.maximumWidth: 260
        text: (root.player?.trackTitle ?? "") + (root.player?.trackArtist ? "  ·  " + root.player.trackArtist : "")
        elide: Text.ElideRight
        color: root.player?.isPlaying ? Theme.text : Theme.muted
        font.weight: Font.Medium
    }

    // мини-эквалайзер
    Row {
        Layout.rightMargin: 6
        spacing: 2
        Repeater {
            model: 3
            Rectangle {
                id: bar
                required property int index
                width: 3; radius: 2
                anchors.bottom: parent.bottom
                color: Theme.accent
                height: 4
                property bool playing: root.player?.isPlaying ?? false
                SequentialAnimation on height {
                    running: bar.playing
                    loops: Animation.Infinite
                    NumberAnimation { to: 12 - bar.index * 3; duration: 300 + bar.index * 90; easing.type: Easing.InOutSine }
                    NumberAnimation { to: 4 + bar.index * 2; duration: 260 + bar.index * 70; easing.type: Easing.InOutSine }
                }
                onPlayingChanged: if (!playing) height = 4
            }
        }
        height: 12
    }
}
