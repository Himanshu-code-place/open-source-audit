#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Himanshu Gautam

PACKAGE="git"

# Check installation and show version details
if dpkg -l | grep -q "^ii  $PACKAGE "; then
    echo "$PACKAGE is installed."
    dpkg -l $PACKAGE | grep "^ii"
else
    echo "$PACKAGE is NOT installed. Run: sudo apt install $PACKAGE"
fi

# Package Description using case statement
case $PACKAGE in
    git)     echo "Git: A distributed version control system." ;;
    python3) echo "Python: An interpreted programming language." ;;
    *)       echo "No description available." ;;
Esac
