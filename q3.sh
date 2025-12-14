#!/bin/bash

# Check if exactly 2 arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source_file> <destination_path>"
    exit 1
fi

SOURCE="$1"
DEST="$2"

# Check if source exists and is a regular file
if [ ! -f "$SOURCE" ]; then
    echo "Error: Source file '$SOURCE' does not exist or is not a regular file."
    exit 1
fi

# Check if destination is a directory
if [ -d "$DEST" ]; then
    # If destination is a directory, copy file into it
    cp "$SOURCE" "$DEST/"
    echo "File '$SOURCE' copied to directory '$DEST'."
# If destination ends with / or doesn't exist but parent directory exists
elif [ -e "$DEST" ]; then
    echo "Error: Destination '$DEST' exists and is not a directory."
    exit 1
else
    # Create parent directory if needed
    DEST_DIR=$(dirname "$DEST")
    if [ ! -d "$DEST_DIR" ]; then
        echo "Error: Parent directory '$DEST_DIR' does not exist."
        exit 1
    fi
    cp "$SOURCE" "$DEST"
    echo "File '$SOURCE' copied to '$DEST'."
fi

