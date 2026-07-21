import QtQuick

Item {
    id: root

    property Item source
    property real strength: 0.3
    property int samples: 16
    property real centerX: 0.5
    property real centerY: 0.5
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
        property real strength: root.strength
        property int samples: Math.min(32, Math.max(2, root.samples))
        property vector2d center: Qt.vector2d(root.centerX, root.centerY)
        fragmentShader: "shaders/radialBlur.frag.qsb"
    }
}
