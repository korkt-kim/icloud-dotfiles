#!/usr/bin/env bash

set -e

ICLOUD_DOTFILES="$HOME/Library/Mobile Documents/com~apple~CloudDocs/dotfiles"
CONFIG_DIR="$HOME/.config"

echo "Setting up symlinks from iCloud to local config directories..."

# Function to link a file
link_file() {
  local src_file="$1"
  local target_file="$2"
  local target_dir="$(dirname "$target_file")"

  # Ensure source file exists in iCloud
  if [ ! -f "$src_file" ]; then
    echo "Warning: Source file not found in iCloud: $src_file"
    return 1
  fi

  # Create target directory if it doesn't exist
  mkdir -p "$target_dir"

  # If target exists and is not a symlink, back it up
  if [ -e "$target_file" ] && [ ! -L "$target_file" ]; then
    echo "Backing up existing file: $target_file -> ${target_file}.backup"
    mv "$target_file" "${target_file}.backup"
  # If target is a symlink, remove it to update
  elif [ -L "$target_file" ]; then
    rm "$target_file"
  fi

  # Create symlink
  echo "Linking $src_file -> $target_file"
  ln -s "$src_file" "$target_file"
}

# Link yabai
link_file "$ICLOUD_DOTFILES/yabai/yabairc" "$CONFIG_DIR/yabai/yabairc"

# Link skhd
link_file "$ICLOUD_DOTFILES/skhd/skhdrc" "$CONFIG_DIR/skhd/skhdrc"

# Optional file
if [ -f "$ICLOUD_DOTFILES/skhd/yabai_skhd_shortcuts.md" ]; then
  link_file "$ICLOUD_DOTFILES/skhd/yabai_skhd_shortcuts.md" "$CONFIG_DIR/skhd/yabai_skhd_shortcuts.md"
fi

echo "Done! yabai and skhd configs are now synced with iCloud."
