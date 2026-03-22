#!/bin/bash

# Check if the paramaters are empty
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Illegal number of inputs, need atleast 2 inputs for this script"
    exit 1
fi

# assign params
filesdir=$1
searchstr=$2

# make sure file path exists
if [ -d "$filesdir" ]; then
	echo "Success file path "$filesdir" exists"
else
	echo "Error, filepath given "$filesdir" not exist"
	exit 1
fi
filecount=$(ls -1 "$filesdir" | wc -l)

matchingstr=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $filecount and the number of matching lines are $matchingstr"

