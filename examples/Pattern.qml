import QtQuick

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
