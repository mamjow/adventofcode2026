#!/bin/sh
input="$1"
counts=$(sort "$input" | uniq -c | sort -rn)

product_of_values () {
    awk 'BEGIN {value=1} {value *= $2} END {print value}'
}

printf '%s\n' "$counts" | head -3 | product_of_values
printf '%s\n' "$counts" | tail -3 | product_of_values
