#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec4 color;
};
layout(binding = 1) uniform sampler2D source;
layout(binding = 2) uniform sampler2D blurredSrc;

void main() {
    vec4 src = texture(source, qt_TexCoord0);
    vec4 blur = texture(blurredSrc, qt_TexCoord0);
    float shadow = max(blur.a - src.a, 0.0) * color.a;
    fragColor = mix(vec4(src.rgb, src.a), vec4(color.rgb, 1.0), shadow) * qt_Opacity;
}
