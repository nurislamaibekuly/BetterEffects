import QtQuick

Item {
    id: root

    property Item source
    property color color: "#40000000"
    property real radius: 8.0
    property real spread: 0.0
    property bool autoHideSource: true

    property Item __prevSource: null
    property bool __prevVisible: true

    readonly property real __r: Math.max(0, radius)
    readonly property real __ds: __r > 128 ? 4.0 : (__r > 32 ? 2.0 : 1.0)
    readonly property real __kr: Math.max(1.0, Math.floor(__r / __ds))
    readonly property real __sigma: __kr / 2.7
    readonly property real __pad: Math.ceil(__r)
    readonly property real __texW: Math.ceil(((source ? source.width : width) + __pad * 2) / __ds) || 1
    readonly property real __texH: Math.ceil(((source ? source.height : height) + __pad * 2) / __ds) || 1
    readonly property vector2d __px: Qt.vector2d(1.0 / __texW, 1.0 / __texH)

    onSourceChanged: {
        if (__prevSource)
            __prevSource.visible = __prevVisible
        if (source && autoHideSource) {
            __prevVisible = source.visible
            source.visible = false
        }
        __prevSource = source
    }

    Component.onDestruction: {
        if (source && autoHideSource)
            source.visible = __prevVisible
    }

    ShaderEffectSource {
        id: srcTex
        visible: false
        sourceItem: root.source
        sourceRect: Qt.rect(
            -root.__pad, -root.__pad,
            root.__texW * root.__ds,
            root.__texH * root.__ds)
        width: root.__texW
        height: root.__texH
        smooth: true
    }

    ShaderEffect {
        id: blurH
        visible: false
        width: root.__texW
        height: root.__texH
        layer.enabled: true
        layer.smooth: true

        property real kernelRadius: root.__kr
        property real sigma: root.__sigma
        property var src: srcTex
        property vector2d pixelSize: root.__px.times(Qt.vector2d(1, 0))
        property int transparentBorder: 0

        fragmentShader: "shaders/gaussianBlur.frag.qsb"
    }

    ShaderEffect {
        id: blurV
        visible: false
        width: root.__texW
        height: root.__texH
        layer.enabled: true
        layer.smooth: true

        property real kernelRadius: root.__kr
        property real sigma: root.__sigma
        property var src: blurH
        property vector2d pixelSize: root.__px.times(Qt.vector2d(0, 1))
        property int transparentBorder: 0

        fragmentShader: "shaders/gaussianBlur.frag.qsb"
    }

    ShaderEffect {
        x: -root.__pad
        y: -root.__pad
        width: root.__texW * root.__ds
        height: root.__texH * root.__ds

        property var source: srcTex
        property var blurredSrc: blurV
        property color color: root.color

        fragmentShader: "shaders/innerShadow.frag.qsb"
    }
}
