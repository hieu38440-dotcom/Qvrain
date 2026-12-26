# QuantVRainDrops

Experimental Theos project scaffold for investigating windshield rain effects
in a GTA V iOS port.

## Build

This repository uses Theos and targets arm64 / iOS 15+.

GitHub Actions can be started from **Actions → Build QuantV RainDrops → Run workflow**.

## Current status

This project currently contains:
- A tweak entry point.
- Metal device initialization.
- A clamped rain-intensity state variable.
- A placeholder `RenderHook` class.

**It does not yet render water droplets or hook the game's renderer.**
The target game's renderer ABI, swap-chain implementation, and windshield
material/render pass must be identified and tested before a functional hook
or visual shader can be implemented. Do not install this prototype expecting
a visible rain effect.
