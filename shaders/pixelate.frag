#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float pixelSize;
};
layout(binding = 1) uniform sampler2D src;

void main() {
    vec2 uv = floor(qt_TexCoord0 / pixelSize) * pixelSize + pixelSize * 0.5;
    fragColor = texture(src, uv) * qt_Opacity;
}
