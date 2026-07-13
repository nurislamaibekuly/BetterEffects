import QtQuick
import QtQuick.Controls
import BetterEffects

Rectangle {
    width: 640; height: 600; color: "#2b2b2b"

    Column {
        x: 16; y: 16; spacing: 24

        Label { text: "Shadows & Glow"; font.pixelSize: 20; font.bold: true; color: "white" }

        Column { spacing: 4
            Label { text: "DropShadow (radius: 16, offset: 8,8)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: dsSrc; sourceComponent: pattern; anchors.fill: parent }
                    DropShadow { anchors.fill: parent; source: dsSrc.item
                        radius: 16; color: "#80000000"; horizontalOffset: 8; verticalOffset: 8 }
                }
            }
        }

        Column { spacing: 4
            Label { text: "Glow (radius: 20, yellow glow)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: gSrc; sourceComponent: pattern; anchors.fill: parent }
                    Glow { anchors.fill: parent; source: gSrc.item
                        radius: 20; color: "#80FFDD00" }
                }
            }
        }

        Column { spacing: 4
            Label { text: "InnerShadow (radius: 16, dark)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: isSrc; sourceComponent: pattern; anchors.fill: parent }
                    InnerShadow { anchors.fill: parent; source: isSrc.item
                        radius: 16; color: "#80000000" }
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
            Text {
                anchors.centerIn: parent
                text: "AB"; font.pixelSize: 36; font.bold: true
                color: "#FFFFFF"; opacity: 0.8
            }
            Rectangle {
                x: 8; y: 8; width: 24; height: 24; radius: 12
                color: "#FF6B6B"
                Text { anchors.centerIn: parent; text: "1"; color: "white"; font.bold: true }
            }
        }
    }
}
