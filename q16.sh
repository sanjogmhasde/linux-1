#!/bin/bash
read -p "Enter pattern to search: " pattern

while IFS= read -r line; do
    if [[ "$line" == *"$pattern"* ]]; then
        echo "$line"
        echo "Custom message: Pattern found!"
    fi
done < data.txt

