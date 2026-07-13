import QtQuick

Item {
    id: root

    property Item source
    property real radius: 4.0
    property bool autoHideSource: true

    property Item __prevSource: null
    property bool __prevVisible: true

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
        sourceRect: Qt.rect(0, 0,
            source ? source.width : width,
            source ? source.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        smooth: true
    }

    ShaderEffect {
        id: blurH
        visible: false
        width: srcTex.width
        height: srcTex.height
        layer.enabled: true
        layer.smooth: true

        property real kernelRadius: Math.max(1.0, Math.floor(radius))
        property real sigma: kernelRadius / 2.7
        property var src: srcTex
        property vector2d pixelSize: Qt.vector2d(1.0 / width, 0)
        property int transparentBorder: 1

        fragmentShader: "shaders/gaussianBlur.frag.qsb"
    }

    ShaderEffect {
        id: blurV
        anchors.fill: parent

        property real kernelRadius: Math.max(1.0, Math.floor(radius))
        property real sigma: kernelRadius / 2.7
        property var src: blurH
        property vector2d pixelSize: Qt.vector2d(0, 1.0 / height)
        property int transparentBorder: 1

        fragmentShader: "shaders/gaussianBlur.frag.qsb"
    }
}
