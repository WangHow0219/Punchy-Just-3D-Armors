# [Punchy] Just 3D Armors

Hold a helmet in your palm, carry a chestplate by the top, and tell your trimmed armor apart without leaving the hotbar. **[Punchy] Just 3D Armors** is a Minecraft Java Edition resource pack that adds item-specific first-person poses, 3D armor, and inventory icons that show the trim pattern and material.

[GitHub Releases](https://github.com/WangHow0219/Punchy-Just-3D-Armors/releases) | [Base pack on Modrinth](https://modrinth.com/resourcepack/punchy-just-3d-armors) | [Trim add-on on Modrinth](https://modrinth.com/resourcepack/punchy-just-3d-armors-trim-add-on) | [Changelog](CHANGELOG.md)

![3D armor sets and elytra displayed on armor stands](media/Screenshots/2026-12-18_09.56.28.jpg)

## Base Pack

- **First-person poses:** Helmets, chestplates, leggings, and boots each have their own grip. Elytra and nautilus armor have poses too, with support for both hands.
- **3D worn armor:** Raised shoulder plates, layered leg guards, and shaped boots add depth on players and armor stands.
- **Trim-aware icons:** See 18 trim patterns and 11 materials across 29 armor pieces in your inventory and hotbar. No add-on is needed for these icons.

## Optional Trim Add-on

The **Trim add-on requires the base pack**. It makes trims glow on held armor, players, and armor stands without shaders, keeping the selected trim material's color and extending the pattern over raised knee guards. On Minecraft 26.3, the **v1.1.1 add-on** supports worn-trim glow without shader packs, with supported Iris shader packs via labPBR, and with [ImmersiveVFX](https://www.curseforge.com/minecraft/mc-mods/immersivevfx) via Entity Texture Features (ETF). All three paths are included in one ZIP. The glow is a visual effect, not a light source.

![Glowing armor trims on armor stands at night with Complementary Shaders](media/Project%20page/Complementary%20Shaders_night.png)

## Requirements

For **Minecraft Java Edition 26.3**, use **Java 25** and [Fabric Loader](https://fabricmc.net/use/installer/) **0.19.5 or newer**. Install these client-side mods:

- [Fabric API](https://modrinth.com/mod/fabric-api) and [Punchy!](https://modrinth.com/mod/punchy-fpa) for first-person poses.
- [Entity Model Features (EMF)](https://modrinth.com/mod/entity-model-features) and [Entity Texture Features (ETF)](https://modrinth.com/mod/entitytexturefeatures) for 3D worn armor and its textures.

Optional: [Jacaranda](https://modrinth.com/mod/jacaranda) adds enchantment visuals. [Punchy! Moves](https://modrinth.com/mod/punchymoves) paired with [Fluid & Foolish](https://modrinth.com/resourcepack/fluid-foolish) adds third-person animations. Neither is required by these packs.

## Installation

1. Download the **base pack v1.0.0 ZIP** and, if desired, the **Trim add-on v1.1.1 ZIP** for Minecraft 26.3. On GitHub, use the resource pack ZIPs under **Assets**, not the **Source code** archives. Replace the old add-on ZIP and keep using the existing base pack.
2. In Minecraft, open **Options > Resource Packs > Open Pack Folder**. Put the ZIPs there without extracting them.
3. Enable the base pack above **Punchy!**. If using the Trim add-on, move it above the base pack. The order from top to bottom is:

	```text
	[Punchy] Just 3D Armors Trim add-on (optional)
	[Punchy] Just 3D Armors
	Punchy!
	```

![Resource pack list with the Trim add-on above the base pack and Punchy!](media/Project%20page/layer%20note.png)

The screenshot also shows **Fluid & Foolish**, which is optional.

## Troubleshooting

- **Trims don't glow:** Check the pack order. Without a shader pack, the add-on uses Minecraft's core shaders. With a shader pack, trim visibility and emission are separate: the shader must support and enable an emission mode for that surface.
- **Hand poses look different:** Test in a clean Punchy! profile. Saved pose overrides can take precedence over the pack's defaults.

### Shader compatibility

These results are for **Trim add-on v1.1.0** on Minecraft 26.3 with Iris 1.12.3. Static worn-trim textures and labPBR emission masks are included in a single ZIP. No custom shader patch, additional compatibility mod, or PBR setting change is needed just to show the worn patterns on the tested shader packs. For emission, use a shader mode that reads labPBR emission or the shader's own trim glow option. The resource pack does not enable these options for you.

| Shader pack | Tested setting | Worn pattern | Worn glow |
| --- | --- | --- | --- |
| Complementary Unbound r5.10.1 | labPBR (RP Required) | Visible | Yes |
| Complementary Unbound r5.10.1 | Integrated PBR+ with trim glow enabled | Visible | Yes |
| Solas v3.9 | Advanced Materials with built-in trim glow disabled | Visible | Yes |
| Photon v1.4 | labPBR texture format | Visible | Yes |
| BSL v10.1.9 | Advanced Materials; labPBR 1.3 | Visible | Yes |
| Bliss v2.1.2 | LabPBR emissives only | Visible | Yes |
| ARTShade v0.4B | No relevant material setting found during the test | Visible | Not observed |
| Super Duper Vanilla | Lab PBR 1.3 | Visible | Not observed |

This table covers worn armor on armor stands in the tested scene. Held armor is rendered separately, so a held trim can glow even when the worn trim does not. These results do not imply that emission is enabled by default or that every version of a shader pack behaves identically.

### ImmersiveVFX compatibility

Worn trim glow was tested with [ImmersiveVFX 2.4.0](https://www.curseforge.com/minecraft/mc-mods/immersivevfx) and ETF 7.2.11 on Minecraft 26.3. Enable emissive textures and armor/trim support in ETF. ImmersiveVFX itself is optional.

![Glowing armor trims with ImmersiveVFX](media/Project%20page/ImmersiveVFX-trims.png)

[Additional ImmersiveVFX screenshot](media/Project%20page/ImmersiveVFX-trims-alt.png)

## Build and Test

From the repository root on Windows, keep `tar.exe` available and run the command for the pack you want to build:

```powershell
.\scripts\build.cmd
.\scripts\build.cmd trim 'C:\path\to\Minecraft-26.3-client.jar'
```

With no arguments, the script builds [`src/Base-Pack/`](src/Base-Pack/). The `trim` command builds [`src/Trim-Addon/`](src/Trim-Addon/) and uses the Minecraft 26.3 client JAR to generate the static trim textures, labPBR masks, and ETF emissive textures. Both commands write to `releasedFile/` without overwriting existing ZIPs. Update only the version of the pack you are releasing in the build script and that pack's metadata.

Test both hands, equipped armor, armor stands, and the inventory and hotbar icons. With the optional add-on enabled, check a trimmed piece in low light, including the pattern on the raised knee guards.

## Credits and Permissions

- Armor models: [Just 3D Armors HMI](https://modrinth.com/resourcepack/just-3d-armors) by NagiTheBurgermuncher.
- Inventory trim icons: [Visual: Armor Trims](https://modrinth.com/resourcepack/visual-armor-trims) by thanos, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
- Punchy! integration, pose tuning, trim mapping, and glow effects: WangHow0219.

See [credits and permissions](CREDITS.md) before redistributing assets. No blanket license is granted for this collection.
