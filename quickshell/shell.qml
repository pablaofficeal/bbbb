//@ pragma UseQApplication
//@ pragma IconTheme Papirus-Dark
import QtQuick
import Quickshell
import qs.bar
import qs.popups
import qs.overlays

ShellRoot {
    Variants {
        model: Quickshell.screens
        Bar {}
    }

    Dashboard {}
    Launcher {}
    ThemePicker {}
    PowerMenu {}
    CalendarPopup {}
    MediaPopup {}
    ControlCenter {}
    Toasts {}
    Osd {}
}
