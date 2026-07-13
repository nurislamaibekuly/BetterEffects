import QtQuick
import QtQuick.Controls

ScrollView {
    width: 640; height: 480

    Column {
        spacing: 16; padding: 16

        Label { text: "BetterEffects Examples"; font.pixelSize: 24; font.bold: true }
        Label { text: "Open an example below or run individual files in examples/"; color: "#888" }

        ExampleLink { text: "Blurs — FastBlur, GaussianBlur, MotionBlur, RadialBlur, ZoomBlur"; file: "examples/Blurs.qml" }
        ExampleLink { text: "Color — BrightnessContrast, ColorOverlay, Desaturate, HueSaturation"; file: "examples/Color.qml" }
        ExampleLink { text: "Masking — Threshold, Pixelate, OpacityMask, Mask"; file: "examples/Masking.qml" }
        ExampleLink { text: "Shadows & Glow — DropShadow, Glow, InnerShadow"; file: "examples/Shadows.qml" }
        ExampleLink { text: "Blend — 12 blend modes between two sources"; file: "examples/Blend.qml" }
        ExampleLink { text: "Warp & Displace — coordinate remap and offset distortion"; file: "examples/WarpDisplace.qml" }
    }

    component ExampleLink: Button {
        property string file
        text: parent.text
        flat: true
        contentItem: Text {
            text: parent.text; color: "#4A90D9"
            font.underline: parent.hovered
        }
        onClicked: {
            var c = Qt.createComponent(file)
            if (c.status === Component.Ready)
                c.createObject(null)
            else
                console.error(c.errorString())
        }
    }
}
