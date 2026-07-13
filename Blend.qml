import QtQuick

Item {
    id: root

    property Item source
    property Item background
    property int mode: 0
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
        id: bgTex
        visible: false
        sourceItem: root.background
        sourceRect: Qt.rect(0, 0,
            background ? background.width : width,
            background ? background.height : height)
        width: source ? source.width : width
        height: source ? source.height : height
        smooth: true
    }

    ShaderEffect {
        anchors.fill: parent

        property var source: srcTex
        property var background: bgTex
        property int mode: root.mode

        fragmentShader: "shaders/blend.frag.qsb"
    }
}
