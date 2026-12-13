import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications
import qs
import qs.components
import qs.services

Rectangle {
    id: root
    required property var notif
    property bool toast: false
    property bool hovered: area.containsMouse
    signal closed()

    implicitHeight: col.implicitHeight + 24
    radius: 16
    color: toast ? Theme.popup : Theme.surface
    border.width: 1
    border.color: notif?.urgency === NotificationUrgency.Critical ? Theme.red : toast ? Theme.line : "transparent"

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.MiddleButton
        onClicked: m => {
            if (m.button === Qt.MiddleButton) { root.notif.dismiss(); return }
            const def = root.notif?.actions?.find(a => a.identifier === "default")
            if (def) def.invoke()
            root.closed()
        }
    }

    RowLayout {
        id: col
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 12
        spacing: 12

        ClippingRectangle {
            Layout.alignment: Qt.AlignTop
            implicitWidth: 40; implicitHeight: 40
            radius: 12
            color: Theme.surfaceHi
            Image {
                anchors.fill: parent
                visible: source != ""
                source: root.notif?.image ?? ""
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
            }
            IconImage {
                anchors.centerIn: parent
                implicitSize: 24
                visible: !(root.notif?.image) && status === Image.Ready
                source: root.notif?.appIcon ? Quickshell.iconPath(root.notif.appIcon, true) : ""
            }
            StyledText {
                anchors.centerIn: parent
                visible: !(root.notif?.image) && !(root.notif?.appIcon)
                text: "󰂞"; font.pixelSize: 18; color: Theme.accent
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 3

            RowLayout {
                Layout.fillWidth: true
                StyledText {
                    Layout.fillWidth: true
                    text: root.notif?.appName ?? ""
                    color: Theme.muted
                    font.pixelSize: 10
                    elide: Text.ElideRight
                }
                StyledText { text: root.notif ? Notifs.ago(root.notif) : ""; color: Theme.muted; font.pixelSize: 10 }
                IconButton {
                    icon: "󰅖"; size: 20; iconSize: 12
                    iconColor: Theme.muted
                    onClicked: root.notif.dismiss()
                }
            }
            StyledText {
                Layout.fillWidth: true
                text: root.notif?.summary ?? ""
                font.pixelSize: 13
                font.weight: Font.Bold
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
            }
            StyledText {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.notif?.body ?? ""
                textFormat: Text.StyledText
                color: Theme.secondary
                font.weight: Font.Normal
                wrapMode: Text.Wrap
                maximumLineCount: root.toast ? 3 : 4
                elide: Text.ElideRight
                onLinkActivated: l => Qt.openUrlExternally(l)
            }
            Flow {
                Layout.fillWidth: true
                Layout.topMargin: 4
                spacing: 6
                visible: (root.notif?.actions?.length ?? 0) > 0
                Repeater {
                    model: root.notif?.actions?.filter(a => a.identifier !== "default") ?? []
                    Rectangle {
                        required property var modelData
                        implicitWidth: actLabel.implicitWidth + 20
                        implicitHeight: 26
                        radius: 9
                        color: actArea.containsMouse ? Theme.accent : Theme.surfaceHi
                        StyledText {
                            id: actLabel
                            anchors.centerIn: parent
                            text: modelData.text
                            font.pixelSize: 11
                            color: actArea.containsMouse ? Theme.accentDark : Theme.text
                        }
                        MouseArea { id: actArea; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: { modelData.invoke(); root.closed() } }
                    }
                }
            }
        }
    }
}
