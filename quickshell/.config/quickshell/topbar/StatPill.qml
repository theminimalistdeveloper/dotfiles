import QtQuick

ModulePill {
  id: root

  required property string icon
  property string value: ""
  property string label: ""

  function tooltipTextString() {
    return root.label ? root.label + " · " + root.value : root.value
  }

  implicitWidth: row.width + 22

  Row {
    id: row
    anchors.centerIn: parent
    spacing: 3

    Text {
      anchors.verticalCenter: parent.verticalCenter
      text: root.icon
      font.family: Theme.fontFamily
      font.pixelSize: Theme.iconSize
      font.bold: true
      color: Theme.text
    }

    Text {
      anchors.verticalCenter: parent.verticalCenter
      text: root.value
      font.family: Theme.fontFamily
      font.pixelSize: Theme.fontSize
      font.bold: true
      color: Theme.text
    }
  }
}
