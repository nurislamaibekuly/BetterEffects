import QtQuick
import QtQuick.Controls
import BetterEffects

Rectangle {
    width: 640; height: 700; color: "#2b2b2b"

    Column {
        x: 16; y: 16; spacing: 24

        Label { text: "Blend"; font.pixelSize: 20; font.bold: true; color: "white" }
        Label { text: "Modes: 0=Normal, 1=Multiply, 2=Screen, 3=Overlay, 4=Darken, 5=Lighten, 6=ColorDodge, 7=ColorBurn, 8=HardLight, 9=SoftLight, 10=Difference, 11=Exclusion"; color: "#aaa"; wrapMode: Text.WordWrap; width: 600 }

        Repeater {
            model: [
                { name: "Normal", mode: 0 },
                { name: "Multiply", mode: 1 },
                { name: "Screen", mode: 2 },
                { name: "Overlay", mode: 3 },
                { name: "Color Dodge", mode: 6 }
            ]

            Column { spacing: 4
                Label { text: modelData.name; font.bold: true; color: "#ccc" }
                Row { spacing: 12
                    Loader { sourceComponent: patternA }
                    Loader { sourceComponent: patternB }
                    Item { width: 120; height: 120; clip: true
                        Loader { id: bSrc; sourceComponent: patternA; anchors.fill: parent }
                        Loader { id: bBg; sourceComponent: patternB; anchors.fill: parent }
                        Blend { anchors.fill: parent; source: bSrc.item; background: bBg.item; mode: modelData.mode }
                    }
                }
            }
        }
    }

    Component {
        id: patternA
        Rectangle {
            width: 120; height: 120; radius: 16
            gradient: Gradient {
                GradientStop { position: 0; color: "#4A90D9" }
                GradientStop { position: 1; color: "#7B68EE" }
            }
            Text { anchors.centerIn: parent; text: "A"; font.pixelSize: 48; font.bold: true; color: "#FFFFFF"; opacity: 0.85 }
        }
    }

    Component {
        id: patternB
        Rectangle {
            width: 120; height: 120; radius: 16
            gradient: Gradient {
                GradientStop { position: 0; color: "#FF6B6B" }
                GradientStop { position: 1; color: "#FFA500" }
            }
            Text { anchors.centerIn: parent; text: "B"; font.pixelSize: 48; font.bold: true; color: "#FFFFFF"; opacity: 0.85 }
        }
    }
}
