#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one log file name."
    exit 1
fi

logfile="$1"

# Check if file exists and is readable
if [ ! -f "$logfile" ]; then
    echo "Error: File does not exist."
    exit 1
fi

if [ ! -r "$logfile" ]; then
    echo "Error: File is not readable."
    exit 1
fi

# Count total log entries
total_entries=$(wc -l < "$logfile")

# Count log levels
info_count=$(grep -c " INFO " "$logfile")
warning_count=$(grep -c " WARNING " "$logfile")
error_count=$(grep -c " ERROR " "$logfile")

# Get most recent ERROR message
recent_error=$(grep " ERROR " "$logfile" | tail -n 1)

# Display results
echo "Total log entries: $total_entries"
echo "INFO messages: $info_count"
echo "WARNING messages: $warning_count"
echo "ERROR messages: $error_count"

if [ -n "$recent_error" ]; then
    echo "Most recent ERROR message:"
    echo "$recent_error"
else
    echo "No ERROR messages found."
fi

# Generate report file
date_today=$(date +%Y-%m-%d)
report_file="logsummary_${date_today}.txt"

{
    echo "Log Summary Report - $date_today"
    echo "-----------------------------"
    echo "Total log entries: $total_entries"
    echo "INFO messages: $info_count"
    echo "WARNING messages: $warning_count"
    echo "ERROR messages: $error_count"
    echo
    echo "Most recent ERROR message:"
    echo "${recent_error:-None}"
} > "$report_file"

echo "Report generated: $report_file"
