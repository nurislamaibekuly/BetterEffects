#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float threshold;
    float spread;
};
layout(binding = 1) uniform sampler2D src;

void main() {
    vec4 p = texture(src, qt_TexCoord0);
    float luma = dot(p.rgb, vec3(0.299, 0.587, 0.114));
    float t = smoothstep(max(threshold - spread, 0.0),
                         min(threshold + spread, 1.0), luma);
    fragColor = vec4(p.rgb * t, p.a * t) * qt_Opacity;
}
