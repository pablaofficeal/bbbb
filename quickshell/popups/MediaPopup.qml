import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs
import qs.components
import qs.services

PopupBase {
    id: root
    name: "media"
    boxWidth: 430
    readonly property var p: Media.active

    RowLayout {
        width: parent.width
        spacing: 16

        ClippingRectangle {
            implicitWidth: 120; implicitHeight: 120
            radius: 14
            color: Theme.surfaceHi
            Image {
                id: cover
                anchors.fill: parent
                source: root.p?.trackArtUrl ?? ""
                fillMode: Image.PreserveAspectCrop
                sourceSize: Qt.size(256, 256)
                asynchronous: true
            }
            StyledText {
                anchors.centerIn: parent
                visible: cover.status !== Image.Ready
                text: "󰎆"; font.pixelSize: 40; color: Theme.accent
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            StyledText {
                Layout.fillWidth: true
                text: root.p?.identity ?? ""
                color: Theme.accent
                font.pixelSize: 10
                font.weight: Font.Bold
                font.capitalization: Font.AllUppercase
                font.letterSpacing: 1
            }
            StyledText {
                Layout.fillWidth: true
                text: root.p?.trackTitle ?? ""
                font.pixelSize: 15
                font.weight: Font.Bold
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
            }
            StyledText {
                Layout.fillWidth: true
                text: root.p?.trackArtist ?? ""
                color: Theme.secondary
                font.weight: Font.Medium
                elide: Text.ElideRight
            }

            Item { Layout.fillHeight: true; implicitHeight: 6 }

            // прогресс
            Item {
                Layout.fillWidth: true
                implicitHeight: 10
                visible: (root.p?.length ?? 0) > 0
                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width; height: 4; radius: 2
                    color: Theme.surfaceHi
                    Rectangle {
                        height: parent.height; radius: 2
                        width: parent.width * Math.min(1, (root.p?.position ?? 0) / Math.max(1, root.p?.length ?? 1))
                        color: Theme.accent
                        Behavior on width { NumberAnimation { duration: 900 } }
                    }
                }
                MouseArea {
                    anchors.fill: parent
                    enabled: root.p?.canSeek ?? false
                    cursorShape: Qt.PointingHandCursor
                    onClicked: m => root.p.position = m.x / width * root.p.length
                }
            }
            RowLayout {
                Layout.fillWidth: true
                visible: (root.p?.length ?? 0) > 0
                StyledText { text: Media.fmt(root.p?.position ?? 0); color: Theme.muted; font.pixelSize: 10 }
                Item { Layout.fillWidth: true }
                StyledText { text: Media.fmt(root.p?.length ?? 0); color: Theme.muted; font.pixelSize: 10 }
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 8
                IconButton { icon: "󰒮"; size: 34; iconSize: 17; onClicked: root.p?.previous() }
                IconButton {
                    icon: root.p?.isPlaying ? "󰏤" : "󰐊"
                    size: 40; iconSize: 20
                    active: true
                    onClicked: root.p?.togglePlaying()
                }
                IconButton { icon: "󰒭"; size: 34; iconSize: 17; onClicked: root.p?.next() }
            }
        }
    }
}
