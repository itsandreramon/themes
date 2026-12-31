# Themes

Personal **Cursor Dark** (`Anysphere Dark`) and **GitHub** (`Primer` / Prettylights) theme suites for **IntelliJ IDEA / Android Studio** (New UI & Islands UI) and **Ghostty**.

## Variants

### Cursor Dark (`intellij/cursor/`, `ghostty/`)

| Variant | Editor / Terminal Background | Style |
|---|---|---|
| **Cursor Dark** | `#181818` | Official Cursor Dark (Anysphere Dark) charcoal palette |
| **Cursor Darker** | `#0E0E10` | Deeper obsidian charcoal with richer Cursor Dark hues |
| **Cursor Dark High Contrast** | `#000000` | Pure OLED black canvas with high-contrast syntax hues |

### GitHub (`intellij/github/`)

| Variant | Editor Background | Style |
|---|---|---|
| **GitHub Dark Default** | `#0D1117` | Official GitHub Primer dark UI & Prettylights syntax highlighting |
| **GitHub Dark Dimmed** | `#212830` | Softer Primer dark-dimmed slate palette |
| **GitHub Dark High Contrast** | `#010409` | High-contrast Primer obsidian canvas with vivid syntax hues and crisp borders |
| **GitHub Light Default** | `#FFFFFF` | Official GitHub Primer light Islands UI & Prettylights syntax highlighting |

## IntelliJ IDEA / Android Studio (`intellij/`)

Download `cursor-dark-intellij-theme.jar`, `github-intellij-theme.jar`, or standalone `.icls` files from [GitHub Releases](https://github.com/itsandreramon/themes/releases), or build locally:

```bash
./intellij/build.sh
```

Every push to `main` automatically builds and publishes a GitHub Release versioned `1.0.<commit-count>`.

This outputs to `intellij/dist/` (or pass a custom output directory as the first argument):
- `cursor-dark-intellij-theme.jar` — Cursor Dark Islands UI plugin (`Cursor Dark`, `Cursor Darker`, `Cursor Dark High Contrast`).
- `github-intellij-theme.jar` — GitHub Islands UI plugin (`GitHub Dark Default`, `GitHub Dark Dimmed`, `GitHub Dark High Contrast`, `GitHub Light Default`).
- Standalone `.icls` color schemes for every variant (**Settings → Editor → Color Scheme → Gear icon → Import Scheme...**).

Install either plugin JAR via **Settings → Plugins → Gear icon → Install Plugin from Disk...**, then select the theme under **Settings → Appearance & Behavior → Appearance**.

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
