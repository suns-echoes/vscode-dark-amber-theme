# Dark Amber / Dark Ember (No-Blue)

Warm, **completely blue-free** dark themes for VS Code.
Designed for low blue-light sensitivity and **CDHR1 macular dystrophy**.

Three variants ship in this extension, same rules and same structure:

- **Dark Amber (No-Blue)** — yellow/gold/amber.
- **Dark Ember (No-Blue)** — red-orange: deep red-brown backgrounds, orange text,
  red keywords. See [Dark Ember](#dark-ember-red-orange) below.
- **Dark Ember Deep (No-Blue)** — the same red-orange palette on a near-black
  canvas. See [Dark Ember Deep](#dark-ember-deep-near-black) below.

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

| Role                         | Dark Amber   | Dark Ember   | Dark Ember Deep |
| ---------------------------- | ------------ | ------------ | --------------- |
| Keywords / control / tags    | red `#fb4f00` | red `#ff3300` | red `#ff3300` |
| Storage / operators          | orange `#fe8000` | flame `#ff5200` | flame `#ff5200` |
| Numbers / constants          | coral `#f28400` | coral `#ff5900` | coral `#ff5900` |
| Functions / methods          | gold `#ffd400` | orange `#fe9000` | orange `#fe9000` |
| Types / classes              | tan `#e0a800` | bronze `#ef7900` | bronze `#ef7900` |
| Strings                      | olive `#b8bb00` | ochre `#cf8e00` | ochre `#cf8e00` |
| Properties / namespaces      | amber `#e8c000` | tangerine `#f18800` | tangerine `#f18800` |
| Comments                     | olive `#8a7a00` *(italic)* | brick `#af6900` *(italic)* | brick `#af6900` *(italic)* |
| Default text / variables     | yellow `#f0e000` | amber-orange `#f39a00` | amber-orange `#f39a00` |
| Editor background            | `#1b1500`     | `#221200`     | `#110900` |

## Dark Ember (red-orange)

Ember is not a hand-recolor — it is derived from Amber by a hue rotation that had to
respect the theme's own accessibility rules, because the two constraints fight each
other:

- With blue pinned to `00`, the palette lives in a 2D space of *hue* (0–60°) and
  *value*. The maximum perceptual lightness reachable in that space **falls as hue
  moves toward red**: L\* ≈ 97 at yellow, ≈ 67 at orange, ≈ 53 at pure red.
- Amber separates syntax roles by luminance, and it uses the range up to L\* 94.
  Naively rotating hues toward red would push the bright roles into that ceiling —
  functions, foreground, and strings would flatten into one brightness, and some
  pairs would invert (strings ending up *brighter* than functions).

So Ember rotates hue monotonically (0–62° → 0–42°) and then **re-solves each color's
value** so its lightness follows a monotonic compression of the original, clamped to
what the new hue can actually reach. Role ordering by luminance is preserved exactly;
backgrounds and dim tones keep their original L\* so the UI is no darker.

The cost, stated plainly: the syntax luminance range compresses from L\* 51–94 to
L\* 51–74, so roles sit closer together in brightness than in Amber. Contrast against
the editor background stays usable — foreground text 8.2:1 (WCAG AAA), keywords the
tightest at 5.0:1 (AA) — but if you rely on brightness separation more than hue,
Amber remains the stronger choice.

## Dark Ember Deep (near-black)

Same idea as Ember, one axis changed: the canvas. Ember's background and border
ladder is pushed far down toward black, while **every foreground, accent, and
syntax color is byte-for-byte identical to Ember**.

|            | Ember     | Ember Deep |
| ---------- | --------- | ---------- |
| Deepest bg | `#190e00` | `#0c0700`  |
| Editor bg  | `#221200` | `#110900`  |
| Elevated   | `#2b1600` | `#160b00`  |
| Raised     | `#351b00` | `#1d0f00`  |
| Hover      | `#402100` | `#251300`  |
| Active     | `#4c2800` | `#2f1900`  |

The darkening is a luminance-banded scale, not a flat multiply: the relative
*steps* between background levels are preserved, so panels, hovers, and selections
stay as distinguishable from each other as they are in Ember. Because only the dark
end moved, every contrast ratio strictly improves — foreground text goes from 8.2:1
to 8.9:1, keywords from 5.0:1 to 5.4:1, comments from 4.2:1 to 4.6:1.

Pick this one if Ember's red-brown backgrounds are still too much light for you, or
if you want the syntax colors to read as emissive on black rather than as tinted ink
on brown. Ember proper is the better choice if the warm background itself is part of
what makes the theme comfortable — a near-black canvas raises contrast, which is not
automatically the same as raising comfort.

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
3. Pick **Dark Amber (No-Blue)**, **Dark Ember (No-Blue)** or
   **Dark Ember Deep (No-Blue)**.

The installers detect VS Code, VS Code Insiders, and VSCodium, and install into
each that is present.

## Manual install

Copy this whole folder into your extensions directory as
`aneta.dark-amber-theme-1.0.0`:

- Linux / macOS: `~/.vscode/extensions/`
- Windows: `%USERPROFILE%\.vscode\extensions\`

## Files

- `themes/dark-amber-color-theme.json` — the amber theme (UI `colors`, TextMate
  `tokenColors`, and `semanticTokenColors`).
- `themes/dark-ember-color-theme.json` — the red-orange variant, same key set.
- `themes/dark-ember-deep-color-theme.json` — the near-black red-orange variant.
- `package.json` — extension manifest.
- `install.sh` / `install.bat` — installers.

## Tweaking

All colors live in the files under `themes/`. Each palette is
documented in comment keys at the top of its `colors` block. After editing, run
**Developer: Reload Window** to see changes immediately (no reinstall needed if
you edited the installed copy).
