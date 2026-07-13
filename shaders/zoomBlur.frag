#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 center;
    float strength;
    int samples;
};
layout(binding = 1) uniform sampler2D src;

void main() {
    vec2 dir = qt_TexCoord0 - center;
    vec4 col = vec4(0.0);
    for (int i = 0; i < 32; i++) {
        if (i >= samples) break;
        float t = float(i) / float(samples - 1) * strength;
        col += texture(src, qt_TexCoord0 - dir * t);
    }
    fragColor = col / float(samples) * qt_Opacity;
}
