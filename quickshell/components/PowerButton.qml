import QtQuick
import Quickshell
import qs
import qs.services

// Кнопка питания: опасные действия срабатывают со второго клика
IconButton {
    id: pb
    property var cmd
    property bool confirm: true
    property bool armed: false
    size: 34; iconSize: 15
    iconColor: armed ? Theme.accentDark : Theme.secondary
    activeColor: Theme.red
    active: armed
    onClicked: {
        if (confirm && !armed) { armed = true; disarm.restart(); return }
        armed = false
        Popups.close()
        Quickshell.execDetached(cmd)
    }
    Timer { id: disarm; interval: 2500; onTriggered: pb.armed = false }
}
