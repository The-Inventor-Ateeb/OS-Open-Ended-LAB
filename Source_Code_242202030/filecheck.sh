#!/bin/bash
# Program 4 - File and directory checker

read -p "Enter a file or directory name: " name

if [ -e "$name" ]; then
    echo "'$name' exists."

    if [ -f "$name" ]; then
        echo "Type        : regular file"
    elif [ -d "$name" ]; then
        echo "Type        : directory"
    else
        echo "Type        : something else (link, device etc.)"
    fi

    if [ -r "$name" ]; then
        echo "Read        : yes"
    else
        echo "Read        : no"
    fi

    if [ -w "$name" ]; then
        echo "Write       : yes"
    else
        echo "Write       : no"
    fi
else
    echo "'$name' does not exist."
fi
