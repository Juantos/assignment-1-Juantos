#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Must be two parameters: full path to a file (including filename), text string which will be writen"
    exit 1
fi

if ! mkdir -p "$(dirname "$1")"; then
    echo "Parent directory could not be created"
    exit 1
fi

if ! echo "$2" > "$1" ; then
    echo "File could not be created/could not write on the file"
    exit 1
fi