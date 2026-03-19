#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Illegal number of inputs, need atleast 2 inputs for this script"
    exit 1
fi

echo "$#"

