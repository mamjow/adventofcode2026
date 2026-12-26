#!/bin/sh

input="${1:-input.txt}"
[ -r "$input" ] || {
    echo "cannot read file: $input" >&2; exit 1
}

# print position of a color in the pattern "roygbv".
color_to_num() {
    # r has priority if -p is passed ( only matters for rearrange )
    r_val=0
    if [ "$1" = "-p" ]; then
        r_val=6
        shift
    fi
    case "$1" in
    r) echo "$r_val" ;;
    o) echo 1 ;;
    y) echo 2 ;;
    g) echo 3 ;;
    b) echo 4 ;;
    v) echo 5 ;;
    *)
        echo "unknown color: '$1'" >&2; exit 1
        ;;
    esac
}

# distance between two positions
distance() {
    d=$(($2 - $1))
    # if  is negative or zero, wrap around the 6-color wheel
    if [ "$d" -le 0 ]; then
        d=$((d + 6))
    fi
    echo "$d"
}

walk() {
    pos=0
    total=0
    while read -r c || [ -n "$c" ]; do
        to=$(color_to_num "$c") || exit 1
        total=$((total + $(distance "$pos" "$to")))
        pos=$to
    done
    echo "$total"
}

rearrange() {
    while read -r c || [ -n "$c" ]; do
        # decorate with the number for sorting purposes
        echo "$(color_to_num -p "$c") $c"
    done | sort -rn -k1,1 | cut -d' ' -f2
}

echo day2 part1: "$(fold -w1 "$input" | walk)"
echo day2 part2: "$(fold -w1 "$input" | rearrange | walk)"
