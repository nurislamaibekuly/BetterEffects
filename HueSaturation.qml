import QtQuick

Item {
    id: root

    property Item source
    property real hue: 0.0
    property real saturation: 0.0
    property real lightness: 0.0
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
        anchors.fill: parent
        property var src: srcTex
        property real hue: root.hue
        property real saturation: root.saturation
        property real lightness: root.lightness
        fragmentShader: "shaders/hueSaturation.frag.qsb"
    }
}
