#!/bin/bash

# Prompt the user for a filename
read -p "Enter the filename: " filename

# Check if the file exists
if [ ! -e "$filename" ]; then
    echo "File '$filename' does not exist."
    exit 1
fi

# Check owner permissions
echo "Checking permissions for owner of '$filename':"

if [ -r "$filename" ]; then
    echo "Read permission: YES"
else
    echo "Read permission: NO"
fi

if [ -w "$filename" ]; then
    echo "Write permission: YES"
else
    echo "Write permission: NO"
fi

if [ -x "$filename" ]; then
    echo "Execute permission: YES"
else
    echo "Execute permission: NO"
fi

