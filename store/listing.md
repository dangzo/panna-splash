# KDE Store listing

- **Title:** Panna Splash
- **Category:** Plasma 6 Splashscreens
- **License:** GPL-3.0 (artwork: CC-BY-SA-3.0, CC-BY-SA-4.0 and BSD-3-Clause)
- **Source link:** https://github.com/dangzo/panna-splash
- **Files:** every archive in `dist/`
- **Images:** `screenshots/overview.jpg` first, then the single ones

## Description

Quiet, misty splash screens for Plasma 6, with the openSUSE Geeko or the Slimbook logo.

Pick the file for the version you want:

- Geeko Panna, Geeko Latte, Geeko Icy, Geeko Slate: for openSUSE
- Slimbook Panna, Slimbook Latte, Slimbook Icy, Slimbook Slate: for Slimbook

Then choose it in System Settings → Colors & Themes → Splash Screen.

Credits: openSUSE wallpaper © SUSE (BSD-3-Clause). Geeko button by the openSUSE project
(CC-BY-SA-3.0). Misty hills adapted from the Xen theme by atalhatabak, from the North wallpaper by
Andrey Koshelev (CC-BY-SA-4.0). Slimbook logo by Slimbook (GPL-3.0).

Unofficial community project, not affiliated with or endorsed by SUSE, the openSUSE project or
Slimbook. Names and logos are trademarks of their owners.

## Upload steps

1. Raise `Version` in the `metadata.json` of each package you changed.
2. Run `./scripts/screenshots.sh`, then `./scripts/build.sh`.
3. Upload the archives from `dist/` and the images from `screenshots/`.
