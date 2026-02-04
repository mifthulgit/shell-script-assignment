#!/bin/bash

INPUT="words.txt"

# Pre-process: convert to one word per line and remove punctuation
words=$(tr -sc '[:alnum:]' '\n' < "$INPUT")

# 1. Words containing ONLY vowels (Case Insensitive)
echo "$words" | grep -i '^[aeiou]\+$' > vowels.txt

# 2. Words containing ONLY consonants
echo "$words" | grep -i '^[^aeiou]\+$' > consonants.txt

# 3. Mixed: Start with consonant AND contain at least one vowel
# Logic: Must start with [^aeiou], must contain [aeiou], 
# and cannot be pure consonants (already covered by containing a vowel).
echo "$words" | grep -i '^[^aeiou]' | grep -i '[aeiou]' > mixed.txt

echo "Pattern matching complete."
echo "Results saved to vowels.txt, consonants.txt, and mixed.txt."
