#ifndef RADIANTE_HOOK_RAY_ORIGINS_GLSL
#define RADIANTE_HOOK_RAY_ORIGINS_GLSL

#ifndef SHADOW_SOFTNESS_PLUS
#define SHADOW_SOFTNESS_PLUS 0.25
#endif

vec3 hookShadowOffset() {
    return vec3(0.0);
}

vec3 hookReflectionOffset() {
    return vec3(0.0);
}

#define RADIANTE_HOOK_SHADOW_SOFTNESS 1
float hookShadowSoftness() {
    return clamp(float(SHADOW_SOFTNESS_PLUS), 0.0, 1.0);
}

#endif
