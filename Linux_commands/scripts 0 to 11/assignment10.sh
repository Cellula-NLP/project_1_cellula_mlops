#!/bin/bash
read -p "Enter a file or directory path: " path
if [ ! -e "$path" ]; then
    echo "Path does not exist"
    exit 1
fi
if [ -f "$path" ]; then
    echo "It is a file"
    echo "Filename:"
    echo "$path" | rev | cut -d'/' -f1 | rev
    echo "Extension:"
    echo "$path" | cut -d'.' -f2
    echo "Size:"
    du -h "$path"
    echo "Permissions:"
    ls -l "$path"
    echo "Number of lines:"
    wc -l "$path"
fi
if [ -d "$path" ]; then
    echo "It is a directory"
    echo "Number of files and subdirectories:"
    ls -A "$path" | wc -l
fi
if [ -r "$path" ]; then
    echo "Readable: Yes"
else
    echo "Readable: No"
fi
if [ -w "$path" ]; then
    echo "Writable: Yes"
else
    echo "Writable: No"
fi
if [ -x "$path" ]; then
    echo "Executable: Yes"
else
    echo "Executable: No"
fi
