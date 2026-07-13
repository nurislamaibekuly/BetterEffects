#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float kernelRadius;
    float sigma;
    vec2 pixelSize;
    int transparentBorder;
};
layout(binding = 1) uniform sampler2D src;

const float PI = 3.14159265359;
const float sqrt2PI = sqrt(2.0 * PI);

void main() {
    if (kernelRadius <= 0.0) {
        fragColor = texture(src, qt_TexCoord0) * qt_Opacity;
        return;
    }

    vec4 col = vec4(0.0);
    float sum = 0.0;
    float k = ceil(kernelRadius);

    for (float i = -k; i <= k; ++i) {
        float w = exp(-0.5 * pow(i / sigma, 2.0)) / (sqrt2PI * sigma);
        sum += w;
    }

    for (float i = -k; i <= k; ++i) {
        vec2 coord = qt_TexCoord0 + pixelSize * i;
        float w = exp(-0.5 * pow(i / sigma, 2.0)) / (sqrt2PI * sigma);
        w /= sum;

        if (transparentBorder != 0 &&
            (coord.x < 0.0 || coord.x > 1.0 || coord.y < 0.0 || coord.y > 1.0)) {
            col += vec4(0.0);
        } else {
            col += texture(src, clamp(coord, vec2(0.0), vec2(1.0))) * w;
        }
    }

    fragColor = col * qt_Opacity;
}
