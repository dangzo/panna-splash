# Panna Splash

Quiet, misty splash screens for KDE Plasma 6, with the openSUSE Geeko or the Slimbook logo.

![Panna, latte, icy and slate, with both logos](screenshots/overview.jpg)

The backdrop is there from the first frame, the logo fades in, and a thin line fills as Plasma
loads. On the openSUSE versions, the towers also come into focus.

## Versions

| | For openSUSE | For Slimbook |
| --- | --- | --- |
| **Panna** | [Geeko Panna](screenshots/geeko-panna.jpg) | [Slimbook Panna](screenshots/slimbook-panna.jpg) |
| **Latte** | [Geeko Latte](screenshots/geeko-latte.jpg) | [Slimbook Latte](screenshots/slimbook-latte.jpg) |
| **Icy** | [Geeko Icy](screenshots/geeko-icy.jpg) | [Slimbook Icy](screenshots/slimbook-icy.jpg) |
| **Slate** | [Geeko Slate](screenshots/geeko-slate.jpg) | [Slimbook Slate](screenshots/slimbook-slate.jpg) |

Slate is the dark pair. Its teal comes from the default openSUSE login screen.

## Install

You need Plasma 6.

**From the KDE Store:** get [Panna Splash - Geeko](https://store.kde.org/p/2385806) or
[Panna Splash - Slimbook](https://store.kde.org/p/2385807), or search for them in **System Settings →
Colors & Themes → Splash Screen → Get New…**.

**All of them**, from a clone of this repository:

```bash
./scripts/install.sh
```

**Just one**, from an archive:

```bash
kpackagetool6 --type Plasma/LookAndFeel --install panna-splash-geeko-latte-1.1.0.tar.gz
```

Then choose it in **System Settings → Colors & Themes → Splash Screen**.

To remove one:

```bash
kpackagetool6 --type Plasma/LookAndFeel --remove panna-splash-geeko-latte
```

## Preview without installing

```bash
ksplashqml --test --nofork "$PWD/packages/panna-splash-geeko-latte"
```

Add `--window` before the path to see it in a window.

## Development

| Path | What it is |
| --- | --- |
| `packages/` | One complete Plasma package per version |
| `screenshots/` | Images for this page and the KDE Store |
| `store/` | KDE Store listing text and upload steps |
| `scripts/build.sh` | Builds the KDE Store archives into `dist/` |
| `scripts/install.sh` | Installs or upgrades every version for your user |
| `scripts/screenshots.sh` | Renders the screenshots and package previews again |
| `scripts/render-backdrops.sh` | Recreates the backdrops from their source artwork |

## Credits and license

The code is [GPL-3.0-or-later](LICENSE). The artwork keeps the license of its source:

| Artwork | Source | License |
| --- | --- | --- |
| Towers | Default openSUSE wallpaper, [openSUSE/branding](https://github.com/openSUSE/branding), © 2018 SUSE | [BSD-3-Clause](LICENSES/BSD-3-Clause-SUSE.txt) |
| Geeko button | [openSUSE/artwork](https://github.com/openSUSE/artwork/tree/master/logos/buttons) | [CC-BY-SA-3.0](LICENSES/CC-BY-SA-3.0.txt) |
| Misty hills | [Xen theme](https://github.com/atalhatabak/xen-kde-theme) by atalhatabak, from the North wallpaper by Andrey Koshelev ([Manjaro Breath](https://gitlab.manjaro.org/artwork/themes/breath)) | [CC-BY-SA-4.0](LICENSES/CC-BY-SA-4.0.txt) |
| Slimbook logo | [Slimbook-Team/slimbook_service](https://github.com/Slimbook-Team/slimbook_service) | [GPL-3.0](LICENSE) |

The backdrops and the Geeko button were recoloured, and the Slimbook logo's canvas was cropped.
Each package has the details in `contents/splash/images/CREDITS.md`.

This is an unofficial community project. It is not affiliated with or endorsed by SUSE, the openSUSE
project or Slimbook. Their names and logos are trademarks of their owners, and the licenses above do
not grant trademark rights.
