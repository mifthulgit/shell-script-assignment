#!/bin/bash

dir1="dirA"
dir2="dirB"

echo "--- Comparing $dir1 and $dir2 ---"

# 1. Files only in dirA
echo -e "\n[Files only in $dir1]:"
comm -23 <(ls $dir1 | sort) <(ls $dir2 | sort)

# 2. Files only in dirB
echo -e "\n[Files only in $dir2]:"
comm -13 <(ls $dir1 | sort) <(ls $dir2 | sort)

# 3. Content check for common files
echo -e "\n[Common Files Content Check]:"
common_files=$(comm -12 <(ls $dir1 | sort) <(ls $dir2 | sort))

for file in $common_files; do
    if cmp -s "$dir1/$file" "$dir2/$file"; then
        echo "$file: MATCH"
    else
        echo "$file: DIFFERENT CONTENT"
    fi
done
