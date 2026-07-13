import QtQuick

Item {
    id: root

    property Item source
    property Item warpSource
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
        id: warpTex
        visible: false
        sourceItem: root.warpSource
        sourceRect: Qt.rect(0, 0,
            warpSource ? warpSource.width : width,
            warpSource ? warpSource.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        smooth: false
    }

    ShaderEffect {
        anchors.fill: parent

        property var source: srcTex
        property var warpTable: warpTex

        fragmentShader: "shaders/warp.frag.qsb"
    }
}
