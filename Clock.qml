import Quickshell
import QtQuick

Text {
  id: root

  text: Qt.formatDateTime(clock.date, "dddd d MMMM yyyy | hh:mm")
  color: Theme.colFg

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
}
