import Quickshell
import Quickshell.Bluetooth
import QtQuick

ModulePill {
  id: root

  readonly property var adapter: Bluetooth.defaultAdapter
  readonly property bool hasBluetooth: !!adapter
  readonly property bool powered: adapter ? adapter.enabled : false

  readonly property string icon: powered ? "\uf293" : "\uf294"
  readonly property color iconColor: powered ? Theme.blueMuted : Theme.subtext0

  function tooltipTextString() {
    return "Bluetooth · " + (root.powered ? "on" : "off")
  }

  visible: hasBluetooth
  implicitWidth: row.width + 22

  Row {
    id: row
    anchors.centerIn: parent
    spacing: 6

    Text {
      anchors.verticalCenter: parent.verticalCenter
      text: root.icon
      font.family: Theme.fontFamily
      font.pixelSize: Theme.iconSize
      font.bold: true
      color: root.iconColor
    }
  }

  onClicked: (mouse) => {
    Quickshell.execDetached({ command: ["blueman-manager"] })
  }

  onRightClicked: (mouse) => {
    if (root.adapter) root.adapter.enabled = !root.adapter.enabled
  }
}
