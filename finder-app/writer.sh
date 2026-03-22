#!/bin/bash

writefile=$1
writestr=$2

if [ -z "$writefile" ] || [ -z "$writestr" ]; then
    echo "Error: Two arguments are required."
    echo "Usage: $0 <writefile_path> <writestr>"
    exit 1
fi

# 'dirname' extracts the directory part of the full path
dirpath=$(dirname "$writefile")

if ! mkdir -p "$dirpath"; then
    echo "Error: Could not create directory path $dirpath"
    exit 1
fi

# This will overwrite any existing file at that path
if echo "$writestr" > "$writefile"; then
    # Success (Optional: add a success message if needed for debugging)
    exit 0
else
    echo "Error: File '$writefile' could not be created."
    exit 1
fi
