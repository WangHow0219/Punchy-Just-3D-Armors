#version 330
#extension GL_ARB_separate_shader_objects : require
#ifdef GLINT
#include <minecraft:globals.glsl>
uniform sampler2D GlintSampler;
layout(location = 6) in vec2 glintUV;
#endif
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;
layout(location = 2) in vec4 tint;
layout(location = 5) in vec2 itemUV;
#ifndef OIT_ALPHA_ONLY
layout(location = 0) in float sphereDistance;
layout(location = 1) in float cylinderDistance;
layout(location = 3) in vec4 lighting;
layout(location = 4) in vec4 overlay;
layout(location = 0) out vec4 fragColor;
#endif


bool isHeldTrim(vec4 texel) {
    vec3 code = texel.rgb * 255.0;
    vec2 delta = code.rr - code.gb - vec2(3.0, 7.0);
    return texel.a > 0.99 && all(lessThan(abs(delta), vec2(0.30))) &&
        any(lessThan(abs(code.rrrr - vec4(145.0, 182.0, 218.0, 255.0)), vec4(0.30)));
}

vec3 heldColor(vec3 tintColor, float level) {
    float peak = max(tintColor.r, max(tintColor.g, tintColor.b));
    return tintColor * ((0.65 + 0.35 * level) / max(peak, 0.001));
}

void main() {
    vec4 sampleColor = texture(Sampler0, itemUV);
#ifdef ALPHA_CUTOUT
    if (sampleColor.a < ALPHA_CUTOUT) discard;
#endif
    vec4 pixel = sampleColor * tint;
    if (isHeldTrim(sampleColor)) {
        pixel = vec4(heldColor(tint.rgb, sampleColor.r), tint.a);
    }
    pixel *= ColorModulator;
#ifdef GLINT
    pixel.a = max(pixel.a, GlintAlpha);
#endif
#ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, pixel.a);
#else
    pixel.rgb = mix(overlay.rgb, pixel.rgb, overlay.a);
    if (!isHeldTrim(sampleColor)) pixel *= lighting;
#ifdef GLINT
    vec3 shine = texture(GlintSampler, glintUV).rgb * GlintAlpha;
    pixel.rgb += shine * shine;
#endif
    vec4 haze = FogColor;
#ifdef OIT_ACCUMULATE
    pixel = sampleColorForAccumulation(pixel);
    haze.rgb *= pixel.a;
#endif
    fragColor = apply_fog(pixel, sphereDistance, cylinderDistance,
        FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, haze);
#endif
}