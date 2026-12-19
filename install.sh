#!/usr/bin/env bash

# =============================================================================
# Name: install.sh
# Description: Installs meta-command and meta-import into the same directory
#              on PATH (default: ~/.local/bin).
# =============================================================================

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
BIN_SRC_DIR="$REPO_DIR/bin"
INSTALL_DIR="${1:-${INSTALL_DIR:-$HOME/.local/bin}}"

TOOLS=("meta-command" "meta-import")

usage() {
    cat << 'EOF'
USAGE:
  ./install.sh [install_dir]

ENVIRONMENT:
  INSTALL_DIR   Target directory on PATH (default: ~/.local/bin)
EOF
}

if [[ "${1:-}" == "-h" ]] || [[ "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi

for tool in "${TOOLS[@]}"; do
    src="$BIN_SRC_DIR/$tool"
    if [[ ! -f "$src" ]]; then
        echo "install.sh: missing source script: $src" >&2
        exit 1
    fi
done

mkdir -p "$INSTALL_DIR"

for tool in "${TOOLS[@]}"; do
    src="$BIN_SRC_DIR/$tool"
    dest="$INSTALL_DIR/$tool"
    chmod +x "$src"
    ln -sf "$src" "$dest"
    echo "installed: $dest -> $src"
done

case ":$PATH:" in
    *":$INSTALL_DIR:"*) ;;
    *)
        echo ""
        echo "WARNING: '$INSTALL_DIR' is not currently in your PATH."
        echo "Add it to your shell config (e.g. ~/.bashrc or ~/.zshrc):"
        echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
        ;;
esac
