# Cursor Dark Themes

Personal Cursor Dark (`Anysphere Dark`) theme variants for **IntelliJ IDEA / Android Studio** (New UI & Islands UI) and **Ghostty**.

## Variants

| Variant | Editor / Terminal Background | Style |
|---|---|---|
| **Cursor Dark** | `#181818` | Official Cursor Dark (Anysphere Dark) charcoal palette |
| **Cursor Darker** | `#0E0E10` | Deeper obsidian charcoal with richer Cursor Dark hues |
| **Cursor Dark High Contrast** | `#000000` | Pure OLED black canvas with high-contrast syntax hues |

## IntelliJ IDEA / Android Studio (`intellij/`)

Download `cursor-dark-intellij-theme.jar` (or standalone `.icls` files) from [GitHub Releases](https://github.com/itsandreramon/themes/releases), or build locally:

```bash
./intellij/build.sh
```

To publish a new release, update `<version>` in `intellij/src/META-INF/plugin.xml` and push a matching `v<version>` tag (or trigger the **Build and Release Themes** workflow manually).

This outputs to `intellij/dist/` (or pass a custom output directory as the first argument):
- `cursor-dark-intellij-theme.jar` — install via **Settings → Plugins → Gear icon → Install Plugin from Disk...**, then select the theme under **Settings → Appearance & Behavior → Appearance**.
- `Cursor Dark.icls`, `Cursor Darker.icls`, `Cursor Dark High Contrast.icls` — optional standalone color schemes (**Settings → Editor → Color Scheme → Gear icon → Import Scheme...**).

## Ghostty (`ghostty/`)

Copy the themes into your Ghostty themes directory:

```bash
mkdir -p ~/.config/ghostty/themes
cp ghostty/cursor-* ~/.config/ghostty/themes/
```

Then set one in `~/.config/ghostty/config`:

```ini
theme = cursor-dark
# or: cursor-darker / cursor-dark-high-contrast
```
