#!/bin/bash

FILE="input.txt"

if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found."
    exit 1
fi

# Convert text to a clean list of words (lowercase, no punctuation)
words=$(tr -sc '[:alnum:]' '\n' < "$FILE" | tr '[:upper:]' '[:lower:]' | grep -v '^$')

# 1. Longest Word
longest=$(echo "$words" | awk '{ if (length($0) > max) {max = length($0); word = $0} } END { print word }')

# 2. Shortest Word
shortest=$(echo "$words" | awk 'NR==1 {min = length($0); word = $0} { if (length($0) < min) {min = length($0); word = $0} } END { print word }')

# 3. Average Word Length
avg_length=$(echo "$words" | awk '{ sum += length($0); count++ } END { if (count > 0) print sum / count; else print 0 }')

# 4. Total Unique Words
unique_count=$(echo "$words" | sort | uniq | wc -l)

echo "--- Text Metrics for $FILE ---"
echo "Longest word:      $longest"
echo "Shortest word:     $shortest"
echo "Average length:    $avg_length"
echo "Unique word count: $unique_count"
