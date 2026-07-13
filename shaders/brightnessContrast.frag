#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float brightness;
    float contrast;
};
layout(binding = 1) uniform sampler2D src;

void main() {
    vec4 p = texture(src, qt_TexCoord0);
    float b = 1.0 + brightness;
    float c = 1.0 + contrast;
    vec3 col = (p.rgb - 0.5) * c + 0.5;
    col *= b;
    fragColor = vec4(clamp(col, 0.0, 1.0), p.a) * qt_Opacity;
}
