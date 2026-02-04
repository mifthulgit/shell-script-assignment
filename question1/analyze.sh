#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi

path="$1"

# Check if path exists
if [ ! -e "$path" ]; then
    echo "Error: Path does not exist."
    exit 1
fi

# If argument is a file
if [ -f "$path" ]; then
    echo "File analysis for: $path"
    wc "$path"

# If argument is a directory
elif [ -d "$path" ]; then
    echo "Directory analysis for: $path"

    total_files=$(find "$path" -type f | wc -l)
    txt_files=$(find "$path" -type f -name "*.txt" | wc -l)

    echo "Total number of files: $total_files"
    echo "Number of .txt files: $txt_files"

else
    echo "Error: Unsupported file type."
    exit 1
fi
