#!/bin/bash

FILE="marks.txt"
PASS_MARK=33

# Check if file exists
if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found."
    exit 1
fi

# Initialize counters
total_all_pass=0
total_failed_one=0

echo "--- VALIDATING STUDENT RESULTS ---"

# Read file line by line
while IFS=',' read -r roll name m1 m2 m3 || [ -n "$roll" ]; do
    # Skip empty lines
    [ -z "$roll" ] && continue

    fail_count=0
    
    # Check each mark
    (( m1 < PASS_MARK )) && (( fail_count++ ))
    (( m2 < PASS_MARK )) && (( fail_count++ ))
    (( m3 < PASS_MARK )) && (( fail_count++ ))

    # Category: Passed All
    if [ "$fail_count" -eq 0 ]; then
        pass_list+="$roll - $name\n"
        (( total_all_pass++ ))
    
    # Category: Failed exactly ONE
    elif [ "$fail_count" -eq 1 ]; then
        fail_one_list+="$roll - $name\n"
        (( total_failed_one++ ))
    fi

done < "$FILE"

# Output Results
echo -e "\n[Students who passed in ALL subjects]:"
echo -e "${pass_list:-None}"

echo -e "\n[Students who failed in exactly ONE subject]:"
echo -e "${fail_one_list:-None}"

echo "----------------------------------"
echo "Summary Statistics:"
echo "Passed All: $total_all_pass"
echo "Failed Exactly One: $total_failed_one"