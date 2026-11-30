import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root

  property int cpu: 0
  property int ram: 0
  property int disk: 0
  property int sysTemp: 0
  property string gpuTemp: "--"

  readonly property string cpuIcon: "\uf2db"
  readonly property string ramIcon: "\uf1c0"
  readonly property string diskIcon: "\uf0a0"
  readonly property string tempIcon: "\uf2c9"
  readonly property string gpuIcon: "\uf4bc"

  readonly property string sysTempDisplay: root.sysTemp > 0 ? root.sysTemp + "\u00b0" : "--"

  implicitHeight: Theme.barHeight - 12
  implicitWidth: statsRow.width

  Process {
    id: statsProc
    command: ["sh", "-lc", "exec \"$HOME/.config/scripts/system-stats.sh\""]
    running: true
    stdout: StdioCollector {
      onStreamFinished: {
        const tokens = this.text.trim().split(/\s+/)
        root.cpu = parseInt(tokens[0], 10) || 0
        root.ram = parseInt(tokens[1], 10) || 0
        root.disk = parseInt(tokens[2], 10) || 0
        root.sysTemp = parseInt(tokens[3], 10) || 0
        const g = parseInt(tokens[4], 10)
        root.gpuTemp = Number.isFinite(g) && g > 0 ? g + "\u00b0" : "--"
      }
    }
  }

  Timer {
    interval: 5000
    running: true
    repeat: true
    onTriggered: statsProc.running = true
  }

  Row {
    id: statsRow
    anchors.centerIn: parent
    spacing: 2.5

    StatPill {
      icon: root.cpuIcon
      value: root.cpu + "%"
      label: "CPU"
    }

    StatPill {
      icon: root.ramIcon
      value: root.ram + "%"
      label: "RAM"
    }

    StatPill {
      icon: root.diskIcon
      value: root.disk + "%"
      label: "Disk"
    }

    StatPill {
      icon: root.tempIcon
      value: root.sysTempDisplay
      label: "Temp"
    }

    StatPill {
      icon: root.gpuIcon
      value: root.gpuTemp
      label: "GPU"
      visible: root.gpuTemp !== "--"
    }
  }
}
