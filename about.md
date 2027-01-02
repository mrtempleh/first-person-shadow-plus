# First Person Shadow Plus

A Radiante shader pack focused on first-person player shadows. It adds controls for whether the player model can cast shadows from local lights and take part in global lighting, plus a slider for sun and moon shadow softness.

## What it changes

- **Placed lights:** toggle first-person player shadows from torches, lanterns and other placed block lights.
- **Held-item light:** toggle whether the first-person player model casts shadows from the light source held by the player.
- **Held-light position:** optionally use an approximate third-person-style position for held lights in first person. It uses the camera's horizontal facing as the body direction and assumes the standard player scale; it affects both hands. Off keeps Radiante's normal first-person position.
- **Global Illumination:** toggle the player model in global illumination, including bounced sunlight and radiance-cache rays.
- **Glass refraction:** toggle Flux's view-ray bending at glass entry and exit. Total internal reflection is retained inside the material; the setting is on by default and adds no rays.
- **Shadow softness:** adjust sun and moon shadows from sharpest (0) through Radiante's normal softness (1) to very soft shadows (5). The default is 0.25.

## Install and configure

1. Install Radiante 1.6.0 or newer.
2. Put this pack's folder in `radiante/shaderpacks/`.
3. In game, open Radiante's settings with **F6**, choose **Shader Packs**, and select **First Person Shadow Plus**.
4. Open this pack's settings to change the player-shadow options, held-light position mode, and shadow-softness slider.

The settings are independent. Turn off **Global Illumination** if the player should not affect bounced sunlight or radiance-cache rays.

## Compatibility

- Minimum Radiante version declared by this pack: **1.6.0**.
- Minecraft version in the author's local Radiante profile: **26.4.1**. Other versions should be checked with their matching Radiante release.

## License and attribution

GPL-3.0. This pack includes modified Radiante shader sources, including `common/block_light.glsl`, `world/flux/flux_hooks.glsl` and `world/flux/through.comp`; see `LICENSE.txt` and the source comments for attribution.
