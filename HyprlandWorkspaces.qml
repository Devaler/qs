import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

RowLayout {
  id: workspaces

  Repeater {
    model: Hyprland.workspaces

    Rectangle {
      implicitWidth: workspaceText.implicitWidth + 12
      implicitHeight: workspaceText.implicitHeight + 4
      radius: 0
      visible: !modelData.name.startsWith("special:")

      color: "transparent"
      border.width: 2
      border.color: modelData.focused ? Theme.colActive : Theme.colUnactive

      Text {
        id: workspaceText
        anchors.centerIn: parent
        text: modelData.name
        color: modelData.focused ? Theme.colActive : Theme.colUnactive
        font.pixelSize: 15
      }

      MouseArea {
        anchors.fill: parent
        onClicked: {
          modelData.activate()
        }
      }
    }
  }
}
