import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.components
// import qs.widgets
// import qs.services as Service

ShellRoot {
	// PanelWindow {
	// 	id: root

  //   // Theme
  //   property color colBg: "#1a1b26"
  //   property color colFg: "#a9b1d6"
  //   property color colMuted: "#444b6a"
  //   property color colCyan: "#0db9d7"
  //   property color colBlue: "#7aa2f7"
  //   property color colYellow: "#e0af68"
  //   property string fontFamily: "Kreadon"
  //   property int fontSize: 20
		
  //   anchors.top: true
  //   anchors.left: true
  //   anchors.right: true
  //   implicitHeight: 30
  //   color: colBg

	// 	RowLayout {
	// 		// anchors.fill: parent
	// 		anchors.margins: 8
	// 		spacing: 8

	// 		// Workspaces
	// 		Repeater {
	// 				model: 9
	// 				Text {
	// 						property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
	// 						property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
	// 						text: index + 1
	// 						color: isActive ? root.colCyan : (ws ? root.colBlue : root.colMuted)
	// 						font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
	// 						MouseArea {
	// 								anchors.fill: parent
	// 								onClicked: Hyprland.dispatch("workspace " + (index + 1))
	// 						}
	// 				}
	// 		}

	// 		Item { Layout.fillWidth: true }

	// 		Text {
	// 			// anchors.centerIn: parent
	// 			text: "Hello world"
	// 			color: "#a9b1d6"
	// 		}

	// 		Item { Layout.fillWidth: true }

	// 		Text {
	// 			// anchors.centerIn: parent
	// 			text: "Hello"
	// 			color: "#a9b1d6"
	// 		}
	// 	}
	// }

	Bar {
		left: [
			Text {
				text: "Hello"
			}
		]
	}

	// Variants {
	// 	model: Quickshell.screens

	// 	Bar {
	// 		display: "DP-1" // outputs to display on (does nothing if using bar in conjunction with variants)
	// 		                // if not provided will default to primary display
	// 		height: 38 // set the height of the bar
	// 		anchor: Edges.Top // anchor points **note** only top or bottom edges accepted for now
	// 		left: [
	// 			Network {},
	// 			Bluetooth {},
	// 			Audio {}
	// 		]
	// 		centre: [
	// 		]
	// 		right: [
	// 			SystemTray {},
	// 			UpdateNotifier {
	// 				notifyOn: 50 // number of updates before notifying
	// 			},
	// 			ColourPicker {},
	// 			Caffeine {},
	// 			Redeye {},
	// 			Weather {},
	// 			DateTime {
	// 				stack: false
	// 			},
	// 			PowerManagement {},
	// 			NotificationTray {}
	// 		]
	// 	}
	// }

	// NotificationToasts {
	// 	anchors: Edges.Left | Edges.Right // anchor points (edges left+right will centre)
	// 	displays: [] // outputs to display on (empty list will display on all outputs)
	// }

	// services to start up
	// Component.onCompleted: {
	// }
}
