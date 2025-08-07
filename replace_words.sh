#!/bin/bash

# Check if a filename is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

filename="$1"

# Replace "give" with "learning" from 5th line onwards, only if line contains "welcome"
awk 'NR<5 {print} NR>=5 && /welcome/ {gsub(/give/, "learning"); print} NR>=5 && !/welcome/ {print}' "$filename" > temp && mv temp "$filename"

echo "Replacement done in file: $filename"

