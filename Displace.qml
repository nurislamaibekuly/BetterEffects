import QtQuick

Item {
    id: root

    property Item source
    property Item displacementSource
    property real scale: 0.5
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

    ShaderEffectSource {
        id: dispTex
        visible: false
        sourceItem: root.displacementSource
        sourceRect: Qt.rect(0, 0,
            displacementSource ? displacementSource.width : width,
            displacementSource ? displacementSource.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        smooth: false
    }

    ShaderEffect {
        anchors.fill: parent

        property var source: srcTex
        property var displacement: dispTex
        property real scale: root.scale

        fragmentShader: "shaders/displace.frag.qsb"
    }
}
