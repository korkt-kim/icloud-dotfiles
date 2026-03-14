#!/usr/bin/env bash

set -e

ICLOUD_DOTFILES="$HOME/Library/Mobile Documents/com~apple~CloudDocs/dotfiles"
CONFIG_DIR="$HOME/.config"
LAUNCH_AGENTS_DIR="$HOME/Library/LaunchAgents"

echo "Setting up symlinks from iCloud to local config directories..."

# Function to link a file or directory
link_path() {
  local src_path="$1"
  local target_path="$2"
  local target_parent_dir="$(dirname "$target_path")"

  # Ensure source path exists in iCloud
  if [ ! -e "$src_path" ]; then
    echo "Warning: Source path not found in iCloud: $src_path"
    return 1
  fi

  # Create target parent directory if it doesn't exist
  mkdir -p "$target_parent_dir"

  # If target exists and is not a symlink, back it up
  if [ -e "$target_path" ] && [ ! -L "$target_path" ]; then
    echo "Backing up existing path: $target_path -> ${target_path}.backup"
    mv "$target_path" "${target_path}.backup"
  # If target is a symlink, remove it to update
  elif [ -L "$target_path" ]; then
    rm "$target_path"
  fi

  # Create symlink
  echo "Linking $src_path -> $target_path"
  ln -s "$src_path" "$target_path"
}

# 1. Link yabai
link_path "$ICLOUD_DOTFILES/yabai/yabairc" "$CONFIG_DIR/yabai/yabairc"

# 2. Link skhd
link_path "$ICLOUD_DOTFILES/skhd/skhdrc" "$CONFIG_DIR/skhd/skhdrc"
if [ -f "$ICLOUD_DOTFILES/skhd/yabai_skhd_shortcuts.md" ]; then
  link_path "$ICLOUD_DOTFILES/skhd/yabai_skhd_shortcuts.md" "$CONFIG_DIR/skhd/yabai_skhd_shortcuts.md"
fi

# 3. Link opencode configs & scripts
# Note: We link the whole directory or individual files. Since opencode dir has many things, 
# linking the whole directory is often cleaner if we want everything synced.
# However, if node_modules are present, we might want to link files individually or use a cleaner approach.
# For now, linking the directory to ensure all scripts and multi-wifi configs are synced.
if [ -d "$ICLOUD_DOTFILES/opencode" ]; then
  link_path "$ICLOUD_DOTFILES/opencode" "$CONFIG_DIR/opencode"
fi

# 4. Link LaunchAgents and Load them
PLIST_NAME="com.opencode.wifi-config-switcher.plist"
if [ -f "$ICLOUD_DOTFILES/launch-agents/$PLIST_NAME" ]; then
  link_path "$ICLOUD_DOTFILES/launch-agents/$PLIST_NAME" "$LAUNCH_AGENTS_DIR/$PLIST_NAME"
  
  echo "Loading LaunchAgent: $PLIST_NAME"
  # Unload if already loaded to refresh
  launchctl unload "$LAUNCH_AGENTS_DIR/$PLIST_NAME" 2>/dev/null || true
  launchctl load "$LAUNCH_AGENTS_DIR/$PLIST_NAME"
fi

echo "Done! All configs and scripts are now synced with iCloud."
