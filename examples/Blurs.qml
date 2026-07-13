import QtQuick
import QtQuick.Controls
import BetterEffects

Rectangle {
    width: 640; height: 900; color: "#2b2b2b"

    Column {
        x: 16; y: 16; spacing: 24

        Label { text: "Blurs"; font.pixelSize: 20; font.bold: true; color: "white" }

        // --- FastBlur ---
        Column { spacing: 4
            Label { text: "FastBlur (radius: 8)"; font.bold: true; color: "#ccc" }
            Item { width: 180; height: 120
                clip: true
                Loader { id: fbSrc; sourceComponent: pattern; anchors.fill: parent }
                FastBlur { id: fb; anchors.fill: parent; source: fbSrc.item; radius: 8 }
            }
        }

        // --- GaussianBlur ---
        Column { spacing: 4
            Label { text: "GaussianBlur (radius: 64, auto-downsampled)"; font.bold: true; color: "#ccc" }
            Item { width: 180; height: 120
                clip: true
                Loader { id: gbSrc; sourceComponent: pattern; anchors.fill: parent }
                GaussianBlur { id: gb; anchors.fill: parent; source: gbSrc.item; radius: 64 }
            }
        }

        // --- MotionBlur ---
        Column { spacing: 4
            Label { text: "MotionBlur (dir: 80px horizontal)"; font.bold: true; color: "#ccc" }
            Item { width: 180; height: 120
                clip: true
                Loader { id: mbSrc; sourceComponent: pattern; anchors.fill: parent }
                MotionBlur { anchors.fill: parent; source: mbSrc.item; samples: 16; directionX: 80 }
            }
        }

        // --- RadialBlur ---
        Column { spacing: 4
            Label { text: "RadialBlur (strength: 0.4)"; font.bold: true; color: "#ccc" }
            Item { width: 180; height: 120
                clip: true
                Loader { id: rbSrc; sourceComponent: pattern; anchors.fill: parent }
                RadialBlur { anchors.fill: parent; source: rbSrc.item; samples: 16; strength: 0.4 }
            }
        }

        // --- ZoomBlur ---
        Column { spacing: 4
            Label { text: "ZoomBlur (strength: 0.3)"; font.bold: true; color: "#ccc" }
            Item { width: 180; height: 120
                clip: true
                Loader { id: zbSrc; sourceComponent: pattern; anchors.fill: parent }
                ZoomBlur { anchors.fill: parent; source: zbSrc.item; samples: 16; strength: 0.3 }
            }
        }
    }

    Component {
        id: pattern
        Rectangle {
            width: 180; height: 120; radius: 16
            gradient: Gradient {
                GradientStop { position: 0; color: "#4A90D9" }
                GradientStop { position: 1; color: "#7B68EE" }
            }
            Text {
                anchors.centerIn: parent
                text: "AB"; font.pixelSize: 48; font.bold: true
                color: "#FFFFFF"; opacity: 0.8
            }
            Rectangle {
                x: 12; y: 12; width: 32; height: 32; radius: 16
                color: "#FF6B6B"
                Text { anchors.centerIn: parent; text: "1"; color: "white"; font.bold: true; font.pixelSize: 16 }
            }
        }
    }
}
