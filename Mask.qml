import QtQuick

Item {
    id: root

    property Item source
    property Item maskSource
    property bool invert: false
    property real threshold: 0.0
    property real spread: 1.0

    property real __srcW: source ? source.width : width
    property real __srcH: source ? source.height : height

    property vector2d maskOffset: Qt.vector2d(
        maskSource ? (maskSource.x - root.x) / __srcW : 0,
        maskSource ? (maskSource.y - root.y) / __srcH : 0)
    property vector2d maskScale: Qt.vector2d(
        maskSource ? maskSource.width / __srcW : 1,
        maskSource ? maskSource.height / __srcH : 1)

    ShaderEffectSource {
        id: srcTex
        visible: false
        sourceItem: root.source
        sourceRect: Qt.rect(0, 0, __srcW, __srcH)
        width: __srcW
        height: __srcH
        hideSource: true
        smooth: true
    }

    ShaderEffectSource {
        id: maskTex
        visible: false
        sourceItem: root.maskSource
        sourceRect: Qt.rect(0, 0,
            root.maskSource ? root.maskSource.width : width,
            root.maskSource ? root.maskSource.height : height)
        width: root.maskSource ? root.maskSource.width : width
        height: root.maskSource ? root.maskSource.height : height
        hideSource: true
        smooth: true
    }

    ShaderEffect {
        anchors.fill: parent

        property var source: srcTex
        property var maskSource: maskTex
        property real threshold: root.threshold
        property real spread: root.spread
        property int invert: root.invert ? 1 : 0
        property vector2d maskOffset: root.maskOffset
        property vector2d maskScale: root.maskScale

        fragmentShader: "shaders/mask.frag.qsb"
    }
}
