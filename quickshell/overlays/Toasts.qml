import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import qs
import qs.popups
import qs.services

// Всплывающие уведомления в правом верхнем углу
PanelWindow {
    id: root
    visible: Notifs.toasts.length > 0 && Popups.open !== "control"
    color: "transparent"
    WlrLayershell.namespace: "quickshell:notifications"
    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; right: true }
    margins.top: Theme.barHeight + 6
    margins.right: 8
    implicitWidth: 380
    implicitHeight: Math.max(1, col.implicitHeight)

    Column {
        id: col
        width: parent.width
        spacing: 8

        Repeater {
            model: Notifs.toasts
            delegate: NotifCard {
                id: card
                required property var modelData
                notif: modelData
                toast: true
                width: col.width
                onClosed: Notifs.hideToast(modelData)

                property bool entered: false
                Component.onCompleted: entered = true
                opacity: entered ? 1 : 0
                transform: Translate { x: card.entered ? 0 : 40; Behavior on x { NumberAnimation { duration: 280; easing.type: Easing.OutCubic } } }
                Behavior on opacity { NumberAnimation { duration: 220 } }

                Connections {
                    target: card.modelData
                    function onClosed() { Notifs.hideToast(card.modelData) }
                }

                Timer {
                    running: !card.hovered
                    interval: card.modelData?.urgency === NotificationUrgency.Critical ? 12000
                        : (card.modelData?.expireTimeout > 0 ? card.modelData.expireTimeout : 5500)
                    onTriggered: Notifs.hideToast(card.modelData)
                }
            }
        }
    }
}
