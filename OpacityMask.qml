import QtQuick

Item {
    id: root

    property Item source
    property Item maskSource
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
        id: maskTex
        visible: false
        sourceItem: root.maskSource
        sourceRect: Qt.rect(0, 0,
            maskSource ? maskSource.width : width,
            maskSource ? maskSource.height : height)
        width: maskSource ? maskSource.width : width
        height: maskSource ? maskSource.height : height
        smooth: true
    }

    ShaderEffect {
        anchors.fill: parent
        property var source: srcTex
        property var mask: maskTex
        fragmentShader: "shaders/opacityMask.frag.qsb"
    }
}
