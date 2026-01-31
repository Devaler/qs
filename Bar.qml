import Quickshell

Scope {

  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData

      anchors {
        top: true
        left: true
        right: true
      }
      implicitHeight: 30
      color: Theme.colBg

      Clock {
        anchors.centerIn: parent
      }
      
      Test {
        anchors.centerIn: parent
      }

      HyprlandWorkspaces {
      }
    }
  }
}
