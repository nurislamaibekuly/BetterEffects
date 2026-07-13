#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float desaturation;
};
layout(binding = 1) uniform sampler2D src;

void main() {
    vec4 p = texture(src, qt_TexCoord0);
    float gray = dot(p.rgb, vec3(0.299, 0.587, 0.114));
    fragColor = vec4(mix(p.rgb, vec3(gray), desaturation), p.a) * qt_Opacity;
}
