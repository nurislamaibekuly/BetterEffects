#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    int mode;
};
layout(binding = 1) uniform sampler2D source;
layout(binding = 2) uniform sampler2D background;

vec3 blendNormal(vec3 s, vec3 b) { return s; }
vec3 blendMultiply(vec3 s, vec3 b) { return s * b; }
vec3 blendScreen(vec3 s, vec3 b) { return 1.0 - (1.0 - s) * (1.0 - b); }
vec3 blendOverlay(vec3 s, vec3 b) {
    vec3 r;
    r = step(0.5, b) * (1.0 - 2.0 * (1.0 - s) * (1.0 - b)) + (1.0 - step(0.5, b)) * (2.0 * s * b);
    return r;
}
vec3 blendDarken(vec3 s, vec3 b) { return min(s, b); }
vec3 blendLighten(vec3 s, vec3 b) { return max(s, b); }
vec3 blendColorDodge(vec3 s, vec3 b) { return min(b / (1.0 - s), 1.0); }
vec3 blendColorBurn(vec3 s, vec3 b) { return 1.0 - min((1.0 - b) / s, 1.0); }
vec3 blendHardLight(vec3 s, vec3 b) { return blendOverlay(b, s); }
vec3 blendSoftLight(vec3 s, vec3 b) {
    vec3 r;
    r = (step(0.5, b) * (1.0 - (1.0 - 2.0 * (b - 0.5)) * (1.0 - s))) +
        ((1.0 - step(0.5, b)) * (2.0 * b * s + b * b * (1.0 - 2.0 * s)));
    return r;
}
vec3 blendDifference(vec3 s, vec3 b) { return abs(b - s); }
vec3 blendExclusion(vec3 s, vec3 b) { return b + s - 2.0 * b * s; }

void main() {
    vec4 s = texture(source, qt_TexCoord0);
    vec4 b = texture(background, qt_TexCoord0);
    vec3 col;

    if (mode == 1) col = blendMultiply(s.rgb, b.rgb);
    else if (mode == 2) col = blendScreen(s.rgb, b.rgb);
    else if (mode == 3) col = blendOverlay(s.rgb, b.rgb);
    else if (mode == 4) col = blendDarken(s.rgb, b.rgb);
    else if (mode == 5) col = blendLighten(s.rgb, b.rgb);
    else if (mode == 6) col = blendColorDodge(s.rgb, b.rgb);
    else if (mode == 7) col = blendColorBurn(s.rgb, b.rgb);
    else if (mode == 8) col = blendHardLight(s.rgb, b.rgb);
    else if (mode == 9) col = blendSoftLight(s.rgb, b.rgb);
    else if (mode == 10) col = blendDifference(s.rgb, b.rgb);
    else if (mode == 11) col = blendExclusion(s.rgb, b.rgb);
    else col = blendNormal(s.rgb, b.rgb);

    fragColor = vec4(col, s.a * b.a) * qt_Opacity;
}
