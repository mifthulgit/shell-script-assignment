#!/bin/bash

# Define the pattern: <letters_and_digits>@<letters>.com
PATTERN='^[a-zA-Z0-9]\+@[a-zA-Z]\+\.com$'

# Extract valid emails and invalid emails
grep "$PATTERN" emails.txt > valid.txt
grep -v "$PATTERN" emails.txt > invalid.txt

# Sort and remove duplicates from valid.txt
sort valid.txt | uniq > temp.txt && mv temp.txt valid.txt

echo "Cleaning complete."
