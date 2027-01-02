# First Person Shadow Plus

A Radiante shader pack focused on first-person player shadows, with an optional third-person-style held-light position and adjustable sun and moon shadow softness. The controls use Radiante Flux's shader-pack hooks.

## Features

- Control first-person player shadows from placed block lights.
- Control first-person player shadows from held-item lights.
- Optionally place held-item lights at an **approximate** third-person-style position while in first person. The estimate uses the camera's horizontal facing and assumes the standard player scale; it affects both hands.
- Control whether the first-person player model is included in global-illumination rays.
- Toggle glass refraction in Radiante Flux (on by default), including entry/exit refraction and total internal reflection. When water is behind refracting glass, Flux gives its single mirror ray to the water reflection instead of the glass reflection, so the water does not render black; no extra rays are added.
- Adjust sun and moon shadow softness: sharpest at 0, Radiante's standard softness at 1, and very soft at 5. The default is 0.25.

The held-light position option is off by default. When off, Radiante's normal first-person held-light position is used. Third-person lighting is not changed by this option.

## Requirements

- Radiante **1.6.0** or newer.
- The author's local Radiante profile uses Minecraft **26.4.1**; other Minecraft versions should be checked with their matching Radiante release.

## Install

1. Download the repository ZIP from **Code → Download ZIP**.
2. Extract it and place the extracted repository folder (the folder containing `configs.json`) in `radiante/shaderpacks/`.
3. In Minecraft, open Radiante settings with **F6**, go to **Shader Packs**, and select **First Person Shadow Plus**.
4. Open this pack's settings to configure its options.

## License and attribution

This pack is licensed under **GPL-3.0**. It contains modified shader sources from [Radiante](https://github.com/Gabrieli2806/Radiante), including `common/block_light.glsl`, `world/flux/flux_hooks.glsl` and `world/flux/through.comp`. See [`LICENSE.txt`](LICENSE.txt) and the shader source comments for details.

## Русский

First Person Shadow Plus — шейдерпак для Radiante. Он добавляет настройки теней от модели игрока в режиме от первого лица, мягкости солнечных и лунных теней (от максимально чётких при 0 через штатную мягкость при 1 до очень мягких при 5), а также дополнительный **приближённый** режим положения света предмета в руке, похожий на третье лицо. Преломление стекла в Radiante Flux включено по умолчанию и отключается в настройках. Если за стеклом видна вода, единственный отражающий луч Flux назначается отражению воды, а не стекла, поэтому вода не выглядит чёрной; дополнительных лучей не добавляется.

Минимальная версия Radiante — **1.6.0**. В локальном профиле автора используется Minecraft **26.4.1**. Установите папку `first-person-shadow-plus` в `radiante/shaderpacks/`, затем выберите пак в настройках Radiante (**F6 → Shader Packs**).
