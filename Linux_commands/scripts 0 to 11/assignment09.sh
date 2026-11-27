#!/bin/bash
read -p "Enter project name: " proj_name
read -p "Enter number of directories: " num_dirs
if [ -z "$proj_name" ]; then
    echo "Error: Project name cannot be empty"
    exit 1
fi
if [ -d "$proj_name" ]; then
    echo "Error: Directory already exists"
    exit 1
fi
mkdir "$proj_name"
cd "$proj_name"
mkdir src
mkdir tests
mkdir docs
mkdir config
touch src/main.py
touch tests/test_main.py
touch docs/README.md
touch config/settings.conf
ls -R
echo "Success: $proj_name created with $num_dirs directories"
cd ..
