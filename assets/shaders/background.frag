
#version 460 core

#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uPhase;

uniform vec4 uBackground;
uniform vec4 uPrimary;
uniform vec4 uSecondary;

uniform float uWaveScale;
uniform float uWaveAmplitude;
uniform float uGlassOpacity;
uniform float uGlow;
uniform float uReflection;

out vec4 fragColor;

float bell(float value, float width) {
    float x = value / width;
    return exp(-x * x);
}

void main() {
    vec2 fragCoord = FlutterFragCoord().xy;

    vec2 uv = fragCoord / max(uSize, vec2(1.0));

    float aspect = uSize.x / max(uSize.y, 1.0);

    vec2 p = (uv - 0.5) * vec2(aspect, 1.0);

    float phase = uPhase;
    float scale = max(uWaveScale, 0.15);
    float amplitude = uWaveAmplitude;

    float glass = uGlassOpacity;
    float glow = uGlow;
    float reflection = uReflection;

    // Background atmosphere.

    vec3 color = uBackground.rgb;

    float vignette = 1.0 - smoothstep(
        0.2,
        1.35,
        length(p * vec2(0.72, 1.0))
    );

    float ambient = bell(uv.y - 0.12, 0.75);

    color += uPrimary.rgb *
        ambient *
        0.055 *
        uPrimary.a;

    color += uSecondary.rgb *
        vignette *
        0.035 *
        uSecondary.a;

    color *= 0.84 + vignette * 0.16;

    // Vertical atmospheric light fields.

    float columnA = p.x - (
        0.30 +
        sin(p.y * 2.0 * scale + phase) * 0.08
    );

    float columnB = p.x - (
        -0.42 +
        sin(p.y * 1.65 * scale - phase * 2.0) * 0.07
    );

    float atmosphereA = bell(columnA, 0.42);
    float atmosphereB = bell(columnB, 0.48);

    color += uPrimary.rgb *
        atmosphereA *
        glow *
        0.065;

    color += uSecondary.rgb *
        atmosphereB *
        glow *
        0.055;

    // First glass wave.

    float waveA =
        sin(p.x * 1.25 * scale + phase) *
        0.14 *
        amplitude;

    waveA +=
        sin(p.x * 2.3 * scale - phase * 2.0) *
        0.035 *
        amplitude;

    float centerA = -0.22 + p.x * 0.08 + waveA;

    float distanceA = p.y - centerA;

    float bodyA = bell(distanceA, 0.16);
    float haloA = bell(distanceA, 0.29);

    float edgeA = bell(distanceA + 0.118, 0.012);

    float shineA = bell(distanceA + 0.035, 0.024);

    shineA *= 0.55 + 0.45 *
        cos(p.x * 1.55 + phase);

    // Translucent material.

    color = mix(
        color,
        uPrimary.rgb,
        bodyA * glass * 0.18 * uPrimary.a
    );

    // Soft illumination.

    color += uPrimary.rgb *
        haloA *
        glow *
        0.08;

    // Reflective glass edge.

    color += vec3(0.82, 0.94, 1.0) *
        edgeA *
        reflection *
        0.20;

    // Moving specular highlight.

    color += mix(
        uPrimary.rgb,
        vec3(1.0),
        0.7
    ) *
        shineA *
        reflection *
        0.065;

    // Second glass wave.

    float waveB =
        sin(p.x * 0.90 * scale - phase * 2.0) *
        0.13 *
        amplitude;

    waveB +=
        sin(p.x * 1.7 * scale + phase) *
        0.04 *
        amplitude;

    float centerB = 0.20 - p.x * 0.10 + waveB;

    float distanceB = p.y - centerB;

    float bodyB = bell(distanceB, 0.21);
    float haloB = bell(distanceB, 0.36);

    float edgeB = bell(distanceB - 0.155, 0.013);

    float shineB = bell(distanceB - 0.02, 0.035);

    shineB *= 0.55 + 0.45 *
        cos(p.x * 1.2 - phase * 2.0);

    color = mix(
        color,
        uSecondary.rgb,
        bodyB * glass * 0.15 * uSecondary.a
    );

    color += uSecondary.rgb *
        haloB *
        glow *
        0.075;

    color += vec3(0.85, 0.95, 1.0) *
        edgeB *
        reflection *
        0.18;

    color += mix(
        uSecondary.rgb,
        vec3(1.0),
        0.7
    ) *
        shineB *
        reflection *
        0.055;

    // Thin flowing glass filament.

    float waveC =
        sin(p.x * 1.5 * scale + phase * 3.0) *
        0.07 *
        amplitude;

    float centerC = 0.02 + p.x * 0.18 + waveC;

    float distanceC = p.y - centerC;

    float filament = bell(distanceC, 0.042);

    color += mix(
        uPrimary.rgb,
        uSecondary.rgb,
        0.5
    ) *
        filament *
        glass *
        0.055;

    // Opaque background.

    fragColor = vec4(color, 1.0);
}
