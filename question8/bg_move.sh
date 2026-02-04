#!/bin/bash

# Check if a directory path is provided
if [ -z "$1" ] || [ ! -d "$1" ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

TARGET_DIR="$1"
BACKUP_DIR="$TARGET_DIR/backup"

# Create the backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "Starting move operations from $TARGET_DIR to $BACKUP_DIR..."
echo "Script PID: $$"

# Loop through files in the target directory
for file in "$TARGET_DIR"/*; do
    # Ensure we are moving files only, not the backup directory itself
    if [ -f "$file" ]; then
        mv "$file" "$BACKUP_DIR/" &
        echo "Moving $(basename "$file") - Background PID: $!"
    fi
done

# Wait for all background processes to complete
wait
echo "All background move operations are finished."
