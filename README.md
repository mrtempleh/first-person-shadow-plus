# First Person Shadow Plus

A Radiante PT shader pack focused on first-person player shadows, with an optional third-person-style held-light position and adjustable sun and moon shadow softness.

## Features

- Control first-person player shadows from placed block lights.
- Control first-person player shadows from held-item lights.
- Optionally place held-item lights at an **approximate** third-person-style position while in first person. The estimate uses the camera's horizontal facing and assumes the standard player scale; it affects both hands.
- Control whether the first-person player model is included in global-illumination rays.
- Adjust sun and moon shadow softness. The default is 0.25.

The held-light position option is off by default. When off, Radiante's normal first-person held-light position is used. Third-person lighting is not changed by this option.

## Requirements

- Radiante **1.3.0** or newer.
- The author's local Radiante profile uses Minecraft **26.4.1**; other Minecraft versions should be checked with their matching Radiante release.

## Install

1. Download the repository ZIP from **Code → Download ZIP**.
2. Extract it and place the extracted repository folder (the folder containing `configs.json`) in `radiante/shaderpacks/`.
3. In Minecraft, open Radiante settings with **F6**, go to **Shader Packs**, and select **First Person Shadow Plus**.
4. Open this pack's settings to configure its options.

## License and attribution

This pack is licensed under **GPL-3.0**. It contains a modified copy of `common/block_light.glsl` from [Radiante](https://github.com/Gabrieli2806/Radiante). See [`LICENSE.txt`](LICENSE.txt) and the shader source comments for details.

## Русский

First Person Shadow Plus — шейдерпак для Radiante PT. Он добавляет настройки теней от модели игрока в режиме от первого лица, мягкости солнечных и лунных теней, а также дополнительный **приближённый** режим положения света предмета в руке, похожий на третье лицо.

Минимальная версия Radiante — **1.3.0**. В локальном профиле автора используется Minecraft **26.4.1**. Установите папку `first-person-shadow-plus` в `radiante/shaderpacks/`, затем выберите пак в настройках Radiante (**F6 → Shader Packs**).
