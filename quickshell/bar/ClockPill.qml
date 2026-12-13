import QtQuick
import qs
import qs.components
import qs.services

Island {
    hoverable: true
    padding: 14
    spacing: 8
    onClicked: Popups.toggle("calendar")

    StyledText {
        text: Time.format("HH:mm")
        font.pixelSize: 13
        font.weight: Font.Bold
    }
    Rectangle { implicitWidth: 4; implicitHeight: 4; radius: 2; color: Theme.accent }
    StyledText {
        text: Time.format("ddd, d MMM")
        color: Theme.secondary
        font.weight: Font.Medium
    }
}
