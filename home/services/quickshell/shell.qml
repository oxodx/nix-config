//@ pragma UseQApplication
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

ShellRoot {
  id: root

  Connections {
    target: Quickshell
    function onReloadCompleted() {
      Quickshell.inhibitReloadPopup();
    }
    function onReloadFailed(errorString) {
      Quickshell.inhibitReloadPopup();
    }
  }

  property var colors: QtObject {
    property color background: "#1a1b26"
    property color foreground: "#a9b1d6"
    property color muted: "#444b6a"
    property color cyan: "#0db9d7"
    property color blue: "#7aa2f7"
    property color yellow: "#e0af68"
  }
  property var font: QtObject {
    property string family: "JetBrainsMono Nerd Font"
    property int size: 14
  }

  Variants {
    model: Quickshell.screens

    PanelWindow {
      id: barWindow
      WlrLayershell.namespace: "quickshell:bar"
      required property var modelData
      screen: modelData

      anchors.top: true
      anchors.left: true
      anchors.right: true
      implicitHeight: 30
      color: root.colors.background

      RowLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 8

        Repeater {
          model: 9
          Text {
            id: label
            property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
            property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
            text: index + 1
            color: isActive ? root.colors.cyan : (ws ? root.colors.blue : root.colors.muted)
            font {
              family: root.font.family
              pixelSize: root.font.size
              bold: true
            }
            MouseArea {
              anchors.fill: parent
              onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${index + 1} })`)
            }
          }
        }

        Item {
          Layout.fillWidth: true
        }

        Text {
          id: clock
          color: root.colors.blue
          font {
            family: root.font.family
            pixelSize: root.font.size
            bold: true
          }
          text: Qt.formatDateTime(new Date(), "ddd, MMM dd - HH:mm")
          Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clock.text = Qt.formatDateTime(new Date(), "ddd, MMM dd - HH:mm")
          }
        }
      }
    }
  }
}
