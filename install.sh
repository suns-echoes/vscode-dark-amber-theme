#!/usr/bin/env bash
# Dark Amber (No-Blue) theme installer for Linux / macOS.
# Copies the extension into every detected VS Code variant's extensions folder.
# No dependencies required (no vsce / npm).

set -euo pipefail

EXT_ID="aneta.dark-amber-theme-1.0.0"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Dark Amber (No-Blue) — installer"
echo "Source: $SRC_DIR"
echo

# Candidate extensions directories for the common VS Code variants.
CANDIDATES=(
  "$HOME/.vscode/extensions"
  "$HOME/.vscode-insiders/extensions"
  "$HOME/.vscode-oss/extensions"
  "$HOME/.vscode-server/extensions"
)

installed=0
for base in "${CANDIDATES[@]}"; do
  # Install into a variant only if its parent config dir already exists,
  # except for stable ~/.vscode which we create on demand as the default.
  parent="$(dirname "$base")"
  if [ "$base" = "$HOME/.vscode/extensions" ] || [ -d "$parent" ]; then
    target="$base/$EXT_ID"
    mkdir -p "$target/themes"
    cp "$SRC_DIR/package.json" "$target/package.json"
    cp "$SRC_DIR/themes/dark-amber-color-theme.json" "$target/themes/dark-amber-color-theme.json"
    cp "$SRC_DIR/themes/dark-ember-color-theme.json" "$target/themes/dark-ember-color-theme.json"
    cp "$SRC_DIR/themes/dark-ember-deep-color-theme.json" "$target/themes/dark-ember-deep-color-theme.json"
    [ -f "$SRC_DIR/README.md" ] && cp "$SRC_DIR/README.md" "$target/README.md"
    # Copying over existing files leaves the folder's own mtime untouched, and
    # VS Code may key its cached manifest on that. Bump it so an upgrade that
    # adds a theme is actually noticed.
    touch "$target"
    echo "  installed -> $target"
    installed=$((installed + 1))
  fi
done

echo
if [ "$installed" -eq 0 ]; then
  echo "No VS Code installation detected. Nothing was installed."
  exit 1
fi

cat <<'EOF'

Done. To activate:
  1. Fully restart VS Code (or run "Developer: Reload Window" from the
     Command Palette, Ctrl/Cmd+Shift+P).
  2. Open the Command Palette and run "Preferences: Color Theme".
  3. Choose "Dark Amber (No-Blue)", "Dark Ember (No-Blue)" or "Dark Ember Deep (No-Blue)".

EOF
