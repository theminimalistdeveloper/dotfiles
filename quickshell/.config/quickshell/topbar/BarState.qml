pragma Singleton
import QtQuick

QtObject {
  property string focusedTitle: ""

  property var tooltipAnchor
  property string tooltipText: ""
  property bool tooltipShown: false
}
