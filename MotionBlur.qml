import QtQuick

Item {
    id: root

    property Item source
    property int samples: 16
    property real directionX: 1.0
    property real directionY: 0.0
    property bool autoHideSource: true

    ShaderEffectSource {
        id: srcTex
        visible: false
        sourceItem: root.source
        hideSource: root.autoHideSource
        sourceRect: Qt.rect(0, 0,
            source ? source.width : width,
            source ? source.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        smooth: true
    }

    ShaderEffect {
        anchors.fill: parent
        property var src: srcTex
        property int samples: Math.min(32, Math.max(2, root.samples))
        property vector2d direction: Qt.vector2d(root.directionX / width, root.directionY / height)
        fragmentShader: "shaders/motionBlur.frag.qsb"
    }
}
