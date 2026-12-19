#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Must be two parameters: path to dir on filesystem, text string which will be searched"
    exit 1
fi


if [ ! -d "$1" ]; then
    echo "Must provide a valid directory"
    exit 1
fi

FILE_COUNT=$(find "$1" -type f | wc -l)
MATCH_COUNT=$(grep -r "$2" "$1" | wc -l)

echo "The number of files are "$FILE_COUNT" and the number of matching lines are "$MATCH_COUNT""