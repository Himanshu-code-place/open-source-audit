#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Himanshu Gautam

echo "--- Open Source Manifesto Creator ---"
echo "Please answer the following to generate your audit statement:"
echo ""

# Interactive User Input
read -p "1. Name a critical open-source tool you use: " TOOL
read -p "2. What does 'Software Freedom' mean to you? " FREEDOM
read -p "3. What is your ultimate goal to build? " BUILD

# Variables for the Final Document
DATE=$(date "+%B %d, %Y")
USER_ID=$(whoami)
OUTPUT="manifesto_${USER_ID}.txt"

# Generating the Manifesto (Using File Redirection)
echo "==========================================" > "$OUTPUT"
echo "       OFFICIAL FOSS MANIFESTO            " >> "$OUTPUT"
echo "==========================================" >> "$OUTPUT"
echo "Date: $DATE" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "I, $USER_ID, believe that open-source tools like '$TOOL'" >> "$OUTPUT"
echo "are the backbone of modern innovation. To me, freedom" >> "$OUTPUT"
echo "in technology means: $FREEDOM." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "By leveraging these global liberties, I aspire to" >> "$OUTPUT"
echo "successfully build $BUILD." >> "$OUTPUT"
echo "==========================================" >> "$OUTPUT"

# Display Final Result
echo ""
echo "Success: Manifesto saved to $OUTPUT"
echo "------------------------------------------"
cat "$OUTPUT"
