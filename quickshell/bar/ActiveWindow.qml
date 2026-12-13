import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import qs
import qs.components

Island {
    id: root
    readonly property var win: ToplevelManager.activeToplevel
    readonly property var entry: win ? (DesktopEntries.applications.values.length, DesktopEntries.heuristicLookup(win.appId)) : null
    visible: !!win && win.title !== ""
    padding: 12
    spacing: 8

    IconImage {
        implicitSize: 16
        source: Quickshell.iconPath(root.entry?.icon ?? root.win?.appId ?? "", true) || Quickshell.iconPath("application-x-executable")
    }

    StyledText {
        Layout.maximumWidth: 340
        text: {
            const t = root.win?.title ?? ""
            return t.replace(/ [-—] (Visual Studio Code|Mozilla Firefox|Brave|Google Chrome|Chromium)$/, "")
        }
        elide: Text.ElideRight
        color: Theme.secondary
        font.weight: Font.Medium
    }
}
