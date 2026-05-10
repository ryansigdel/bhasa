#!/usr/bin/env bash
# I link bhasa into ~/.local/bin and add that directory to your PATH in shell config
# so you can run `bhasa script.bhasa` from any folder in any terminal (after reload).
# I also try ~/.local/bin alternatives that are already on PATH (Homebrew /usr/local).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="${REPO}/bin/bhasa"
TARGET_DIR="${HOME}/.local/bin"
TARGET="${TARGET_DIR}/bhasa"

echo "== Bhasa install =="
echo "Repository: $REPO"

if ! command -v java >/dev/null 2>&1; then
  echo "error: 'java' not found. Install a JDK and add it to your PATH." >&2
  exit 1
fi
if ! command -v javac >/dev/null 2>&1; then
  echo "error: 'javac' not found. Install a JDK (not only JRE) and add it to your PATH." >&2
  exit 1
fi

if [[ ! -f "$SOURCE" ]]; then
  echo "error: missing $SOURCE" >&2
  exit 1
fi
chmod +x "$SOURCE" 2>/dev/null || true

mkdir -p "$TARGET_DIR"
ln -sf "$SOURCE" "$TARGET"
echo "Installed symlink: $TARGET -> $SOURCE"

# If these dirs are on your PATH already (typical on macOS), `bhasa` works without reloading shell.
link_if_writable() {
  local dir="$1"
  local name="${2:-bhasa}"
  if [[ -d "$dir" && -w "$dir" ]]; then
    ln -sf "$SOURCE" "${dir}/${name}"
    echo "Also installed (already on many PATHs): ${dir}/${name}"
  fi
}
link_if_writable "/opt/homebrew/bin"
link_if_writable "/usr/local/bin"

echo ""
echo "Compiling interpreter (first run may take a moment)..."
(cd "$REPO" && javac com/fisk/bhasa/*.java)
echo "Compile OK."

MARKER="# Bhasa interpreter PATH (added by install.sh)"
PATH_LINE='export PATH="$HOME/.local/bin:$PATH"'

append_path_block() {
  local config_file="$1"
  [[ -f "$config_file" ]] || touch "$config_file"
  if grep -qF "$MARKER" "$config_file" 2>/dev/null; then
    echo "PATH block already present in $config_file — skipping."
  else
    {
      echo ""
      echo "$MARKER"
      echo "$PATH_LINE"
    } >> "$config_file"
    echo "Appended ~/.local/bin to PATH in $config_file"
  fi
}

# ~/.zshenv is read by every zsh (including some IDE / non-interactive cases).
append_path_block "${HOME}/.zshenv"
# Interactive zsh reads ~/.zshrc; login shells often read ~/.zprofile.
append_path_block "${HOME}/.zshrc"
append_path_block "${HOME}/.zprofile"
# Bash (some terminals / scripts).
append_path_block "${HOME}/.bash_profile"
append_path_block "${HOME}/.bashrc"

echo ""
echo "== Done =="
echo "Try now (should work in this terminal if Homebrew /usr/local link succeeded):"
echo "  command -v bhasa && bhasa \"$REPO/example.bhasa\""
echo ""
echo "If bhasa is still not found, reload:"
echo "  source ~/.zshenv 2>/dev/null; source ~/.zshrc && source ~/.zprofile"
echo "Or open a new terminal."
echo ""
echo "One-shot for this shell only:"
echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
echo "  bhasa \"$REPO/example.bhasa\""
echo ""
echo "Without PATH, from repo root:"
echo "  ./bin/bhasa example.bhasa"
