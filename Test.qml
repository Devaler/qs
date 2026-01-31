import QtQuick
import QtQuick.Layouts

RowLayout {
  id: colorsPopUp
  
  Repeater {
    model: Theme.colorsList
    
    Rectangle {
      color: modelData.color
    }
  }
}
