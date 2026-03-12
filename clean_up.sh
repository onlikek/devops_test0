#!/bin/bash

echo "hello, $USER! Starting clean up process..."

if [ -f main.log ]; then
rm main.log
    echo "Removing main.log..."
else
    echo "main.log not found, skipping..."
fi

if [ -d archive ]; then
    echo "archive directory already exists, skipping..."
else
    mkdir archive
    echo "Creating archive directory..."
fi

if [ -f file.txt ]; then
mv file.txt archive/
    echo "Moving file.txt to archive..."
else
    echo "file.txt not found, skipping..."
fi

echo "Clean up done!"