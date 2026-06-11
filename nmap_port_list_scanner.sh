# By Amine Hanafi (Ghos1h)

# To get open port for every IP, run : rustscan -a <IP_list> > rustscan_result.txt
# Expected rustscan_result.txt format : "10.0.0.1 -> [22,80,445...]"
# Usage ./nmap_bracket_scan.sh


#!/bin/bash

INPUT_FILE="rustscan_result.txt" # Change file here with your "rustscan" result.

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: $INPUT_FILE not found."
    exit 1
fi

echo "Starting scan of bracket-formatted list..."

while IFS= read -r line; do
    # Skip empty lines
    [ -z "$line" ] && continue

    # Extract IP (everything before " ->") and removes trailing spaces and the arrow
    IP=$(echo "$line" | sed 's/ *->.*//')

    # Extract Ports (everything inside [ ... ]) and removes the brackets and spaces
    PORTS=$(echo "$line" | sed 's/.*\[\(.*\)\].*/\1/' | tr -d ' ')

    # Validate extraction
    if [ -z "$IP" ] || [ -z "$PORTS" ]; then
        echo "Skipping malformed line: $line"
        continue
    fi
    echo "Scanning $IP on ports: $PORTS..."

    # Run Nmap
    nmap -sTCV -Pn -open -T4 -p "$PORTS" --open "$IP" >> result.txt #Edit nmap command here if needed.

    echo "----------------------------------------"

done < "$INPUT_FILE"

echo "Scan complete! Results saved to $INPUT_FILE"
