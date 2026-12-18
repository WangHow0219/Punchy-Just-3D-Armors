# [Punchy] Just 3D Armors

Hold a helmet in your palm, carry a chestplate by the top, and tell your trimmed armor apart without leaving the hotbar. **[Punchy] Just 3D Armors** is a Minecraft Java Edition resource pack that adds item-specific first-person poses, 3D armor, and inventory icons that show the trim pattern and material.

[GitHub Releases](https://github.com/WangHow0219/Punchy-Just-3D-Armors/releases/latest) | [Base pack on Modrinth](https://modrinth.com/resourcepack/punchy-just-3d-armors) | [Trim add-on on Modrinth](https://modrinth.com/resourcepack/punchy-just-3d-armors-trim-add-on) | [Changelog](CHANGELOG.md)

![3D armor sets and elytra displayed on armor stands](media/Screenshots/2026-12-18_09.56.28.jpg)

## Base Pack

- **First-person poses:** Helmets, chestplates, leggings, and boots each have their own grip. Elytra and nautilus armor have poses too, with support for both hands.
- **3D worn armor:** Raised shoulder plates, layered leg guards, and shaped boots add depth on players and armor stands.
- **Trim-aware icons:** See 18 trim patterns and 11 materials across 29 armor pieces in your inventory and hotbar. No add-on is needed for these icons.

## Optional Trim Add-on

The **Trim add-on requires the base pack**. It makes trims glow on held armor, players, and armor stands, keeping the selected trim material's color and extending the pattern over raised knee guards. The glow is a visual effect, not a light source.

![Armor stands wearing glowing trims in different materials](media/Screenshots/2026-12-18_09.55.14.jpg)

## Requirements

For **Minecraft Java Edition 26.3**, use **Java 25** and [Fabric Loader](https://fabricmc.net/use/installer/) **0.19.5 or newer**. Install these client-side mods:

- [Fabric API](https://modrinth.com/mod/fabric-api) and [Punchy!](https://modrinth.com/mod/punchy-fpa) for first-person poses.
- [Entity Model Features (EMF)](https://modrinth.com/mod/entity-model-features) and [Entity Texture Features (ETF)](https://modrinth.com/mod/entitytexturefeatures) for 3D worn armor and its textures.

Optional: [Jacaranda](https://modrinth.com/mod/jacaranda) adds enchantment visuals. [Punchy! Moves](https://modrinth.com/mod/punchymoves) paired with [Fluid & Foolish](https://modrinth.com/resourcepack/fluid-foolish) adds third-person animations. Neither is required by these packs.

## Installation

1. Download the **base pack ZIP** and, if you want glowing trims, the **Trim add-on ZIP**. On GitHub, use the ZIPs under **Assets**, not the **Source code** archives.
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

- **Trims don't glow:** Check the pack order and try disabling external shaders or other packs that replace item or entity shaders. The add-on uses Minecraft's core shaders.
- **Hand poses look different:** Test in a clean Punchy! profile. Saved pose overrides can take precedence over the pack's defaults.

## Build and Test

From the repository root on Windows, run the build script with the built-in `tar.exe` available:

```powershell
.\scripts\build.cmd
```

The script packages [`src/Base-Pack/`](src/Base-Pack/) and [`src/Trim-Addon/`](src/Trim-Addon/) into two ZIPs in `dist/`. Move existing ZIPs out of `dist/` before rebuilding. For a new release, update the version in the build script and pack metadata.

Test both hands, equipped armor, armor stands, and the inventory and hotbar icons. With the optional add-on enabled, check a trimmed piece in low light, including the pattern on the raised knee guards.

## Credits and Permissions

- Armor models: [Just 3D Armors HMI](https://modrinth.com/resourcepack/just-3d-armors) by NagiTheBurgermuncher.
- Inventory trim icons: [Visual: Armor Trims](https://modrinth.com/resourcepack/visual-armor-trims) by thanos, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
- Punchy! integration, pose tuning, trim mapping, and glow effects: WangHow0219.

See [credits and permissions](CREDITS.md) before redistributing assets. No blanket license is granted for this collection.
