import QtQuick
import QtQuick.Controls
import BetterEffects

Rectangle {
    width: 640; height: 650; color: "#2b2b2b"

    Column {
        x: 16; y: 16; spacing: 24

        Label { text: "Warp & Displace"; font.pixelSize: 20; font.bold: true; color: "white" }

        Column { spacing: 4
            Label { text: "Displace (scale: 0.3)"; font.bold: true; color: "#ccc" }
            Label { text: "Displaces pattern using itself as displacement map"; color: "#aaa"; font.pixelSize: 11 }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: dSrc; sourceComponent: pattern; anchors.fill: parent }
                    Displace { anchors.fill: parent; source: dSrc.item; displacementSource: dSrc.item; scale: 0.3 }
                }
            }
        }

        Column { spacing: 4
            Label { text: "Warp (full coordinate remap via warp table)"; font.bold: true; color: "#ccc" }
            Label { text: "Uses a warp table where RG = UV coords to sample"; color: "#aaa"; font.pixelSize: 11 }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: wSrc; sourceComponent: pattern; anchors.fill: parent }
                    Warp { anchors.fill: parent; source: wSrc.item; warpSource: wSrc.item }
                }
            }
        }
    }

    Component {
        id: pattern
        Rectangle {
            width: 120; height: 120; radius: 16
            gradient: Gradient {
                GradientStop { position: 0; color: "#4A90D9" }
                GradientStop { position: 1; color: "#7B68EE" }
            }
            Text { anchors.centerIn: parent; text: "AB"; font.pixelSize: 36; font.bold: true; color: "#FFFFFF"; opacity: 0.8 }
            Rectangle {
                x: 8; y: 8; width: 24; height: 24; radius: 12
                color: "#FF6B6B"
                Text { anchors.centerIn: parent; text: "1"; color: "white"; font.bold: true }
            }
        }
    }


}
