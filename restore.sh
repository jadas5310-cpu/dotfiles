#!/bin/sh
set -eu

DOTFILES_DIR=$(cd "$(dirname "$0")" && pwd)
SYSTEMD_USER_DIR="$HOME/.config/systemd/user"

echo "Restoring Debian 13 dotfiles from $DOTFILES_DIR..."

# 1. Symlink shell and editor configs
ln -sfn "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"
ln -sfn "$DOTFILES_DIR/nanorc" "$HOME/.nanorc"

# 2. Restore user systemd timer units if present
if [ -d "$DOTFILES_DIR/systemd" ]; then
    mkdir -p "$SYSTEMD_USER_DIR"
    for unit in "$DOTFILES_DIR/systemd"/*; do
        [ -e "$unit" ] && ln -sfn "$unit" "$SYSTEMD_USER_DIR/$(basename "$unit")"
    done
    systemctl --user daemon-reload
fi

echo "Dotfiles linked! Run 'source ~/.bashrc' to apply shell changes."

