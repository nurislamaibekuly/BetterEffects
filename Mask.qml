import QtQuick

Item {
    id: root

    property Item source
    property Item maskSource
    property bool invert: false
    property real threshold: 0.0
    property real spread: 1.0

    ShaderEffectSource {
        id: srcTex
        visible: false
        sourceItem: root.source
        sourceRect: Qt.rect(0, 0,
            source ? source.width : width,
            source ? source.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        hideSource: true
        smooth: true
    }

    ShaderEffectSource {
        id: maskTex
        visible: false
        sourceItem: root.maskSource
        sourceRect: Qt.rect(0, 0,
            maskSource ? maskSource.width : width,
            maskSource ? maskSource.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        smooth: true
    }

    ShaderEffect {
        anchors.fill: parent

        property var source: srcTex
        property var maskSource: maskTex
        property real threshold: root.threshold
        property real spread: root.spread
        property int invert: root.invert ? 1 : 0

        fragmentShader: "shaders/mask.frag.qsb"
    }
}
