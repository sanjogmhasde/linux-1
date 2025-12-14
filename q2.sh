#!/bin/bash

# Prompt the user for a filename
read -p "Enter a filename: " filename

# Check if the file or directory exists
if [ -e "$filename" ]; then
    echo "'$filename' exists."

    # Check if it is a regular file
    if [ -f "$filename" ]; then
        echo "'$filename' is a regular file."
    
    # Check if it is a directory
    elif [ -d "$filename" ]; then
        echo "'$filename' is a directory."
    
    else
        echo "'$filename' exists but is neither a regular file nor a directory."
    fi
else
    echo "'$filename' does not exist."
fi

