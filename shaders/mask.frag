#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float threshold;
    float spread;
    int invert;
};
layout(binding = 1) uniform sampler2D source;
layout(binding = 2) uniform sampler2D maskSource;

void main() {
    vec4 srcColor = texture(source, qt_TexCoord0);
    float maskAlpha = texture(maskSource, qt_TexCoord0).a;

    float lower = max(0.0, threshold - spread * 0.5);
    float upper = min(1.0, threshold + spread * 0.5);
    maskAlpha = smoothstep(lower, upper, maskAlpha);

    if (invert != 0)
        maskAlpha = 1.0 - maskAlpha;

    fragColor = srcColor * maskAlpha * qt_Opacity;
}
