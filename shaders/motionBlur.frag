#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 direction;
    int samples;
};
layout(binding = 1) uniform sampler2D src;

void main() {
    vec4 col = vec4(0.0);
    vec2 dir = direction / float(samples - 1);
    float halfS = float(samples - 1) * 0.5;
    for (int i = 0; i < 32; i++) {
        if (i >= samples) break;
        float t = float(i) - halfS;
        col += texture(src, qt_TexCoord0 + dir * t);
    }
    fragColor = col / float(samples) * qt_Opacity;
}
