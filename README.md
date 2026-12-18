# [Punchy] Just 3D Armors

Minecraft Java 26.3 resource packs for first-person armor poses, 3D equipment and trim-aware inventory icons.

## Build

From the repository root on Windows, run `.\scripts\build.cmd` with the built-in `tar.exe`. Output goes to `dist/`. Move existing ZIPs out of `dist/` before rebuilding. Update the version in the script and pack metadata for new releases.

- `src/Base-Pack/`: main pack, including Punchy poses and inventory icons.
- `src/Trim-Addon/`: optional glowing trim textures and shaders.
- `media/`: project images and screenshots.

## Test

Install Fabric API, Punchy!, EMF and ETF. Load the base pack above Punchy!, then the optional Trim add-on above the base pack. Check both hands, equipped armor, armor stands and inventory icons. Compare with a clean Punchy profile if saved poses override the defaults.

Review [credits and permissions](CREDITS.md) before sharing any files.