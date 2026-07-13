import QtQuick
import QtQuick.Controls
import BetterEffects

Rectangle {
    width: 640; height: 500; color: "#2b2b2b"

    Column {
        x: 16; y: 16; spacing: 24

        Label { text: "Masking & Distort"; font.pixelSize: 20; font.bold: true; color: "white" }

        Column { spacing: 4
            Label { text: "Threshold (luma cutoff at 0.4)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: tSrc; sourceComponent: pattern; anchors.fill: parent }
                    Threshold { anchors.fill: parent; source: tSrc.item; threshold: 0.4; spread: 0.05 }
                }
            }
        }

        Column { spacing: 4
            Label { text: "Pixelate (pixelSize: 0.04)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: pSrc; sourceComponent: pattern; anchors.fill: parent }
                    Pixelate { anchors.fill: parent; source: pSrc.item; pixelSize: 0.04 }
                }
            }
        }

        Column { spacing: 4
            Label { text: "OpacityMask (mask source = same pattern)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: oSrc; sourceComponent: pattern; anchors.fill: parent }
                    Loader { id: oMask; sourceComponent: pattern; anchors.fill: parent }
                    OpacityMask { anchors.fill: parent; source: oSrc.item; maskSource: oMask.item }
                }
            }
        }

        Column { spacing: 4
            Label { text: "Mask (threshold: 0.3, spread: 0.2)"; font.bold: true; color: "#ccc" }
            Row { spacing: 12
                Loader { sourceComponent: pattern }
                Item { width: 120; height: 120; clip: true
                    Loader { id: mSrc; sourceComponent: pattern; anchors.fill: parent }
                    Mask { anchors.fill: parent; source: mSrc.item; threshold: 0.3; spread: 0.2 }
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
