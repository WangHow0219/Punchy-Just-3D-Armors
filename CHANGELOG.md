# Changelog

## 1.1.1 (Trim add-on only)

- Added ETF emissive textures for worn trims, tested with [ImmersiveVFX 2.4.0](https://www.curseforge.com/minecraft/mc-mods/immersivevfx) and Entity Texture Features 7.2.11 on Minecraft Java 26.3. Keep ETF's emissive textures and armor/trim support enabled.
- Preserved the existing shader-off glow, Iris labPBR emission masks, and held-trim behavior in the same ZIP.
- The base pack stays at v1.0.0. Replace the previous Trim add-on rather than stacking both versions.

## 1.1.0 (Trim add-on only)

- Fixed worn trim patterns disappearing with compatible Iris shader packs on Minecraft Java 26.3. Static trim textures cover 18 patterns and 11 materials while retaining the vanilla palette variants.
- Added labPBR emission masks for worn trims, tuned to about 75% of the maximum emission value. Only the trim pixels are emissive.
- Kept the shader-off glow and existing held-item behavior. Shader-pack glow depends on the active shader and emission settings; no custom shader patch or extra compatibility mod is required for the tested configurations.
- The base pack stays at v1.0.0. Enable this add-on above it.

## 1.0.0

- Added 3D armor and per-item Punchy poses, including elytra and nautilus armor.
- Added inventory icons for 18 trim patterns and 11 materials.
- Added an optional glowing trim pack with overlays for raised knee guards.