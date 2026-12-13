pragma Singleton
import QtQuick
import Quickshell

Singleton {
    readonly property date date: clock.date
    readonly property var ru: Qt.locale("ru_RU")
    function format(fmt) { return ru.toString(clock.date, fmt) }

    SystemClock { id: clock; precision: SystemClock.Seconds }
}
