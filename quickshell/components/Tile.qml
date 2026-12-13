import QtQuick
import QtQuick.Layouts
import qs

// Плитка-переключатель для центра управления
Rectangle {
    id: root
    property string icon
    property string title
    property string subtitle
    property bool active: false
    signal clicked()
    signal rightClicked()

    implicitHeight: 58
    radius: 16
    color: active ? Theme.accentSoft : area.containsMouse ? Theme.surfaceHi : Theme.surface
    border.width: 1
    border.color: active ? Theme.accentLine : "transparent"
    Behavior on color { ColorAnimation { duration: 180 } }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 12
        spacing: 10

        Rectangle {
            implicitWidth: 36; implicitHeight: 36
            radius: 12
            color: root.active ? Theme.accent : Theme.surfaceHi
            Behavior on color { ColorAnimation { duration: 180 } }
            StyledText {
                anchors.centerIn: parent
                text: root.icon
                font.pixelSize: 16
                color: root.active ? Theme.accentDark : Theme.secondary
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1
            StyledText {
                Layout.fillWidth: true
                text: root.title
                elide: Text.ElideRight
            }
            StyledText {
                Layout.fillWidth: true
                text: root.subtitle
                visible: text !== ""
                elide: Text.ElideRight
                color: Theme.muted
                font.pixelSize: 11
                font.weight: Font.Medium
            }
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: m => m.button === Qt.RightButton ? root.rightClicked() : root.clicked()
    }
}
