#!/usr/bin/env bash

# =============================================================================
# Local user-level installer for meta-command
# Installs to ~/.local/bin without requiring root superuser privileges.
# =============================================================================

set -euo pipefail

INSTALL_DIR="$HOME/.local/bin"
SCRIPT_SRC="$(dirname "$(readlink -f "$0")")/bin/meta-command"
BASHRC="$HOME/.bashrc"

echo "==> Installing meta-command into $INSTALL_DIR..."

mkdir -p "$INSTALL_DIR"
cp -f "$SCRIPT_SRC" "$INSTALL_DIR/meta-command"
chmod +x "$INSTALL_DIR/meta-command"

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo "==> Adding $INSTALL_DIR to PATH in$BASHRC..."
    echo '' >> "$BASHRC"
    echo '# Added by meta-command installer' >> "$BASHRC"
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$BASHRC"
fi

COMPLETION_MARKER="# Dynamic completion for meta-commands"

if ! grep -q "$COMPLETION_MARKER" "$BASHRC" 2>/dev/null; then
    echo "==> Adding shell completion rules to $BASHRC..."
    cat << 'EOT' >> "$BASHRC"

# Dynamic completion for meta-commands
_meta_command_completion() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    local cmd="${COMP_WORDS[0]}"

    local target="$cmd"
    while [[ -L "$target" ]]; do
        local link_target
        link_target="$(readlink "$target" 2>/dev/null || true)"
        if [[ "$link_target" != /* ]]; then
            target="$(dirname "$target")/$link_target"
        else
            target="$link_target"
        fi
    done

    local name="$(basename "$target")"
    local cmd_name="$(basename "$cmd")"

    if [[ "$cmd_name" == *"__"* ]] || [[ "$cmd_name" == *"++"* ]] \vert{}\vert{} [[ "$cmd_name" == *"\\_"* ]] || \
       [[ "$name" == *"__"* ]]     || [[ "$name" == *"++"* ]]     \vert{}\vert{} [[ "$name" == *"\\_"* ]]; then
        COMPREPLY=( $(compgen -W "--meta-show" -- "$cur") )
        return 0
    fi
}
complete -F _meta_command_completion -D
EOT
fi

echo "--------------------------------------------------------"
echo " Installation completed successfully!"
echo " To apply changes to your current shell session, run:"
echo "   source ~/.bashrc"
echo "--------------------------------------------------------"
