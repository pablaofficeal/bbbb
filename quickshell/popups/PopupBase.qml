import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs
import qs.services

// Общая основа попапов: стеклянная карточка под панелью с анимацией
PanelWindow {
    id: root
    required property string name
    property int boxWidth: 340
    property int padding: 16
    property bool alignRight: false
    property bool alignLeft: false
    default property alias content: inner.data
    readonly property bool shown: Popups.open === name

    color: "transparent"
    visible: shown || card.opacity > 0.01
    WlrLayershell.namespace: "quickshell:popup"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: shown ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore

    anchors.top: true
    anchors.right: alignRight
    anchors.left: alignLeft
    margins.top: Theme.barHeight + 6
    margins.right: 8
    margins.left: 8

    implicitWidth: boxWidth
    implicitHeight: inner.childrenRect.height + padding * 2 + 12

    HyprlandFocusGrab {
        windows: [root, ...Popups.bars]
        active: root.shown
        onCleared: if (root.shown) Popups.close()
    }

    Rectangle {
        id: card
        width: root.boxWidth
        height: inner.childrenRect.height + root.padding * 2
        radius: 18
        color: Theme.popup
        border.width: 1
        border.color: Theme.line

        opacity: root.shown ? 1 : 0
        transform: Translate { y: root.shown ? 0 : -10; Behavior on y { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } } }
        Behavior on opacity { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }

        Item {
            id: inner
            focus: true
            anchors.fill: parent
            anchors.margins: root.padding
            Keys.onEscapePressed: Popups.close()
        }
    }
}
