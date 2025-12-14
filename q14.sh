#!/bin/bash
read -p "Enter word to replace: " old
read -p "Enter new word: " new

sed -i "s/$old/$new/g" data.txt
echo "Replacement done."

