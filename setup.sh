#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Linking tmux config..."
ln -sf "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"
echo "  ~/.tmux.conf -> $DOTFILES/tmux/.tmux.conf"

echo ""
echo "Done (Linux side)."
echo ""
echo "For WezTerm (Windows side), see README.md."
