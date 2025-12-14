#!/bin/bash
read -p "Enter string to search: " search
read -p "Enter directory: " dir

grep -r "$search" "$dir"

