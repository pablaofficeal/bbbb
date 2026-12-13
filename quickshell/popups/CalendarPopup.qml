import QtQuick
import QtQuick.Layouts
import qs
import qs.components
import qs.services

PopupBase {
    id: root
    name: "calendar"
    boxWidth: 316

    property int year: new Date().getFullYear()
    property int month: new Date().getMonth()
    onShownChanged: if (shown) { const d = new Date(); year = d.getFullYear(); month = d.getMonth() }
    function shift(n) {
        const d = new Date(year, month + n, 1)
        year = d.getFullYear(); month = d.getMonth()
    }

    ColumnLayout {
        width: parent.width
        spacing: 12

        // крупное время
        ColumnLayout {
            spacing: 0
            StyledText {
                text: Time.format("HH:mm")
                font.pixelSize: 44
                font.weight: Font.Bold
                StyledText {
                    anchors.left: parent.right
                    anchors.leftMargin: 4
                    anchors.baseline: parent.baseline
                    text: Time.format("ss")
                    color: Theme.accent
                    font.pixelSize: 16
                }
            }
            StyledText {
                text: { const s = Time.format("dddd, d MMMM yyyy"); return s.charAt(0).toUpperCase() + s.slice(1) }
                color: Theme.secondary
                font.weight: Font.Medium
            }
        }

        Rectangle { Layout.fillWidth: true; implicitHeight: 1; color: Theme.line }

        RowLayout {
            Layout.fillWidth: true
            StyledText {
                Layout.fillWidth: true
                text: { const s = Time.ru.standaloneMonthName(root.month, Locale.LongFormat); return s.charAt(0).toUpperCase() + s.slice(1) + " " + root.year }
                font.pixelSize: 14
                font.weight: Font.Bold
            }
            IconButton { icon: "󰅁"; iconColor: Theme.secondary; onClicked: root.shift(-1) }
            IconButton { icon: "󰃭"; iconColor: Theme.secondary; iconSize: 13; onClicked: { const d = new Date(); root.year = d.getFullYear(); root.month = d.getMonth() } }
            IconButton { icon: "󰅂"; iconColor: Theme.secondary; onClicked: root.shift(1) }
        }

        Grid {
            id: grid
            columns: 7
            columnSpacing: 2
            rowSpacing: 2
            Layout.alignment: Qt.AlignHCenter
            readonly property int cell: 40

            Repeater {
                model: ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Вс"]
                StyledText {
                    required property string modelData
                    required property int index
                    width: grid.cell; height: 24
                    horizontalAlignment: Text.AlignHCenter
                    text: modelData
                    color: index >= 5 ? Theme.red : Theme.muted
                    font.pixelSize: 11
                }
            }

            Repeater {
                model: 42
                delegate: Rectangle {
                    id: day
                    required property int index
                    readonly property int offset: (new Date(root.year, root.month, 1).getDay() + 6) % 7
                    readonly property date d: new Date(root.year, root.month, 1 - offset + index)
                    readonly property bool inMonth: d.getMonth() === root.month
                    readonly property bool today: d.toDateString() === Time.date.toDateString()
                    readonly property bool weekend: index % 7 >= 5

                    width: grid.cell; height: 32
                    radius: 10
                    color: today ? Theme.accent : dayArea.containsMouse ? Theme.hover : "transparent"
                    Behavior on color { ColorAnimation { duration: 120 } }

                    StyledText {
                        anchors.centerIn: parent
                        text: day.d.getDate()
                        font.weight: day.today ? Font.Bold : Font.Medium
                        color: day.today ? Theme.accentDark
                             : !day.inMonth ? Theme.a(Theme.muted, 0.45)
                             : day.weekend ? Theme.red : Theme.text
                    }
                    MouseArea { id: dayArea; anchors.fill: parent; hoverEnabled: true }
                }
            }

            WheelHandler { onWheel: e => root.shift(e.angleDelta.y > 0 ? -1 : 1) }
        }
    }
}
