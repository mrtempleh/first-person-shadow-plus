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
    return clamp(float(SHADOW_SOFTNESS_PLUS), 0.0, 5.0);
}

#define RADIANTE_HOOK_PLAYER_SHADOWS 1
bool hookPlayerShadow(uint light) {
#ifndef PLAYER_SHADOW_BLOCK_LIGHTS
#define PLAYER_SHADOW_BLOCK_LIGHTS 1
#endif
#ifndef PLAYER_SHADOW_HELD_ITEM
#define PLAYER_SHADOW_HELD_ITEM 1
#endif
#ifndef PLAYER_SHADOW_GLOBAL
#define PLAYER_SHADOW_GLOBAL 1
#endif

    if (light == RADIANTE_PLAYER_BLOCK_LIGHT) {
        return int(PLAYER_SHADOW_BLOCK_LIGHTS) != 0;
    }
    if (light == RADIANTE_PLAYER_HELD_LIGHT) {
        return int(PLAYER_SHADOW_HELD_ITEM) != 0;
    }
    if (light == RADIANTE_PLAYER_BOUNCE) {
        return int(PLAYER_SHADOW_GLOBAL) != 0;
    }
    return true;
}

#define RADIANTE_HOOK_HELD_LIGHT_POSITION 1
vec3 hookHeldLightPosition(vec3 position) {
#ifndef HELD_LIGHT_THIRD_PERSON_POSITION
#define HELD_LIGHT_THIRD_PERSON_POSITION 0
#endif
    if (worldUBO.isFirstPerson == 0u || int(HELD_LIGHT_THIRD_PERSON_POSITION) == 0) {
        return position;
    }

    vec3 right = vec3(worldUBO.cameraEffectedViewMatInv * vec4(1.0, 0.0, 0.0, 0.0));
    right.y = 0.0;
    float rightLength2 = dot(right, right);
    if (rightLength2 <= 1e-6) {
        return position;
    }
    right *= inversesqrt(rightLength2);
    vec3 forward = normalize(cross(vec3(0.0, 1.0, 0.0), right));

    // The hand's horizontal offset identifies the side of the player's body.
    float side = sign(dot(position, right));
    if (abs(side) < 0.5) {
        side = 1.0;
    }
    return vec3(0.0, -0.95, 0.0) + right * (0.4 * side) + forward * 0.15;
}

#endif
