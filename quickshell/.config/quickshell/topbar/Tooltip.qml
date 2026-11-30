import Quickshell
import QtQuick

PopupWindow {
  id: root

  property Item anchorItem
  property bool show: false
  property string title: ""

  color: "transparent"
  grabFocus: false
  visible: root.show && root.title.length > 0

  implicitHeight: label.implicitHeight + 16
  implicitWidth: Math.max(40, label.implicitWidth + 24)

  anchor {
    item: root.anchorItem
    gravity: Edges.Bottom
    edges: Edges.Bottom
    adjustment: PopupAdjustment.SlideY
    margins.top: 6
  }

  Rectangle {
    anchors.fill: parent
    radius: 6
    color: Theme.surface1
    border.width: 1
    border.color: Qt.rgba(1, 1, 1, 0.08)

    Text {
      id: label
      anchors.centerIn: parent
      text: root.title
      font.family: Theme.fontFamily
      font.pixelSize: Theme.fontSize
      font.bold: true
      color: Theme.text
    }
  }
}
