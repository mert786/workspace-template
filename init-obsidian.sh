#!/bin/bash

# ==============================================================================
# CONFIGURATION
# The script determines its own location automatically.
# It expects the .obsidian, _task-notes, and _templates folders 
# to be in the same directory as this script.
# ==============================================================================
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_OBSIDIAN="$SCRIPT_DIR/.obsidian"
TEMPLATE_TASKS="$SCRIPT_DIR/_task-notes"
TEMPLATE_TEMPLATES="$SCRIPT_DIR/_templates"

# ==============================================================================
# SCRIPT LOGIC
# ==============================================================================

# 1. Check if a target directory was provided as an argument
if [ -z "$1" ]; then
  echo "Error: Please provide the path to your new project/vault."
  echo "Usage: $0 /path/to/new/project"
  exit 1
fi

DEST_DIR="$1"

# 2. Check if the template .obsidian directory exists next to the script
if [ ! -d "$TEMPLATE_OBSIDIAN" ]; then
  echo "Error: The template setup does not exist at:"
  echo "  $TEMPLATE_OBSIDIAN"
  echo "  Please ensure this script is placed in the same folder as the .obsidian folder."
  exit 1
fi

# 3. Create target directory if it does not exist yet
if [ ! -d "$DEST_DIR" ]; then
  echo "Creating new project directory: $DEST_DIR"
  mkdir -p "$DEST_DIR"
fi

# 4. Check if a .obsidian folder already exists in the target directory
if [ -d "$DEST_DIR/.obsidian" ]; then
  echo "Warning: A .obsidian folder already exists in '$DEST_DIR'!"
  read -p "Do you want to overwrite it? (y/n) " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted. No changes were made."
    exit 1
  fi
  rm -rf "$DEST_DIR/.obsidian"
fi

# 5. Copy the .obsidian setup
echo "Copying Obsidian setup (.obsidian)..."
cp -r "$TEMPLATE_OBSIDIAN" "$DEST_DIR/"

# 6. Copy the _task-notes folder if it exists
if [ -d "$TEMPLATE_TASKS" ]; then
  echo "Copying task notes (_task-notes)..."
  
  # Remove target _task-notes if it already exists to ensure a clean copy
  if [ -d "$DEST_DIR/_task-notes" ]; then
    rm -rf "$DEST_DIR/_task-notes"
  fi
  
  cp -r "$TEMPLATE_TASKS" "$DEST_DIR/"
else
  echo "Notice: '_task-notes' folder not found next to script. Skipping."
fi

# 7. Copy the _templates folder if it exists
if [ -d "$TEMPLATE_TEMPLATES" ]; then
  echo "Copying templates (_templates)..."
  
  # Remove target _templates if it already exists to ensure a clean copy
  if [ -d "$DEST_DIR/_templates" ]; then
    rm -rf "$DEST_DIR/_templates"
  fi
  
  cp -r "$TEMPLATE_TEMPLATES" "$DEST_DIR/"
else
  echo "Notice: '_templates' folder not found next to script. Skipping."
fi

echo "Done! Your new vault in '$DEST_DIR' is ready."