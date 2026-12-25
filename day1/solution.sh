#!/bin/sh

sort input.txt | uniq -c | sort -rn | head -3 | awk 'BEGIN {value=1} {value *= $2} END {print value}'


sort input.txt | uniq -c | sort -rn | tail -3 | awk 'BEGIN {value=1} {value *= $2} END {print value}'
