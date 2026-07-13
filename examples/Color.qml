import QtQuick
import QtQuick.Controls
import BetterEffects

Rectangle {
    width: 640; height: 700; color: "#2b2b2b"

    Column {
        x: 16; y: 16; spacing: 24

        Label { text: "Color Effects"; font.pixelSize: 20; font.bold: true; color: "white" }

        ColorDemo {
            title: "BrightnessContrast (brightness: 0.2, contrast: 0.3)"
            fx: BrightnessContrast { brightness: 0.2; contrast: 0.3 }
        }

        ColorDemo {
            title: "ColorOverlay (red tint)"
            fx: ColorOverlay { color: "#FF6B6B" }
        }

        ColorDemo {
            title: "Desaturate (80% gray)"
            fx: Desaturate { desaturation: 0.8 }
        }

        ColorDemo {
            title: "HueSaturation (hue +0.3, sat +0.3, light +0.1)"
            fx: HueSaturation { hue: 0.3; saturation: 0.3; lightness: 0.1 }
        }
    }

    component ColorDemo: Column {
        property string title
        property QtObject fx

        spacing: 4
        Label { text: title; font.bold: true; color: "#ccc" }
        Row { spacing: 12
            Loader { sourceComponent: pattern }
            Item { width: 120; height: 120; clip: true
                Loader { id: src; sourceComponent: pattern; anchors.fill: parent }
                Loader { anchors.fill: parent; sourceComponent: fx
                    onLoaded: { item.source = src.item; item.autoHideSource = true }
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
