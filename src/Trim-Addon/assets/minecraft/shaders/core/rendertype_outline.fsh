#version 330
#extension GL_ARB_separate_shader_objects : require
#include <minecraft:dynamictransforms.glsl>
uniform sampler2D Sampler0;
layout(location = 0) in vec4 vertexColor;
layout(location = 1) in vec2 texCoord0;
layout(location = 0) out vec4 fragColor;

void main() {
    float alpha = texture(Sampler0, texCoord0).a;
    ivec2 cell = ivec2(floor(texCoord0 * vec2(512.0, 256.0)));
    if (textureSize(Sampler0, 0) == ivec2(512, 256) &&
        all(greaterThanEqual(cell, ivec2(440, 8))) &&
        all(lessThan(cell, ivec2(504, 72)))) {
        if (texelFetch(Sampler0, cell, 0).a < 0.5) discard;
    } else if (alpha == 0.0) {
        discard;
    }
    fragColor = vec4(vertexColor.rgb * ColorModulator.rgb, ColorModulator.a);
}
