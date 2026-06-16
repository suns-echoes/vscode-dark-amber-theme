# Dark Amber (No-Blue)

A warm, **completely blue-free** dark theme for VS Code.
Designed for low blue-light sensitivity and **CDHR1 macular dystrophy**.

## Design rules

- **Zero blue, anywhere.** The blue channel of every single color — UI and
  syntax — is exactly `00`. Not "blue is the lowest channel": there is no blue
  light emitted at all. A side effect worth knowing: with blue forced to zero,
  white, gray, and cream become impossible, so the lightest available tone is
  yellow — the main text is a warm high-contrast yellow (a well-regarded
  low-vision combination on a dark background). Even the integrated terminal's
  ANSI blue / cyan / magenta slots are remapped to warm amber, gold, and coral
  so terminal output stays visible.
- **Separation by luminance, not just hue.** Because blue-cone color
  discrimination is impaired with CDHR1, syntax roles are spread across
  brightness levels (bright gold functions, vivid red keywords, mid olive
  strings, dim taupe comments) so tokens stay distinguishable even when their
  hues sit close together on the warm side of the wheel.
- **Warm dark backgrounds** deep brown with a soft cream foreground to reduce
  glare.

### Syntax palette at a glance

| Role                         | Color        |
| ---------------------------- | ------------ |
| Keywords / control / tags    | red `#fb4f00` |
| Storage / operators          | orange `#fe8000` |
| Numbers / constants          | coral `#f28400` |
| Functions / methods          | gold `#ffd400` |
| Types / classes              | tan `#e0a800` |
| Strings                      | olive `#b8bb00` |
| Properties / namespaces      | amber `#e8c000` |
| Comments                     | olive `#8a7a00` *(italic)* |
| Default text / variables     | yellow `#f0e000` |

## Install

No build tools or dependencies needed — the installer just copies the theme
into your VS Code extensions folder.

**Linux / macOS**

```bash
./install.sh
```

(If needed: `chmod +x install.sh` first.)

**Windows**

```bat
install.bat
```

Then:

1. Fully restart VS Code (or run **Developer: Reload Window**).
2. Open the Command Palette (`Ctrl/Cmd+Shift+P`) → **Preferences: Color Theme**.
3. Pick **Dark Amber (No-Blue)**.

The installers detect VS Code, VS Code Insiders, and VSCodium, and install into
each that is present.

## Manual install

Copy this whole folder into your extensions directory as
`aneta.dark-amber-theme-1.0.0`:

- Linux / macOS: `~/.vscode/extensions/`
- Windows: `%USERPROFILE%\.vscode\extensions\`

## Files

- `themes/dark-amber-color-theme.json` — the theme (UI `colors`, TextMate
  `tokenColors`, and `semanticTokenColors`).
- `package.json` — extension manifest.
- `install.sh` / `install.bat` — installers.

## Tweaking

All colors live in `themes/dark-amber-color-theme.json`. The palette is
documented in comment keys at the top of the `colors` block. After editing, run
**Developer: Reload Window** to see changes immediately (no reinstall needed if
you edited the installed copy).
