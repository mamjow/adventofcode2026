#!/bin/sh
input="${1:-input.txt}"

awk '
{
    for (c = 1; c <= length($0); c++)
        if (substr($0, c, 1) == "#") {
            g[NR, c] = 1
            cnt[NR]++      
            col[NR, cnt[NR]] = c
        }
}
END {
    squares = 0
    for (r = 1; r <= NR; r++)                       # each row
        for (i = 1; i <= cnt[r]; i++)               # each # in the row
            for (j = i + 1; j <= cnt[r]; j++) {     # each # to its right
                k = col[r, j] - col[r, i]
                # print "row " r ": columns " col[r, i] " and " col[r, j] ", k = " k
                if (g[r + k, col[r, i]] && g[r + k, col[r, j]])
                    squares++
            }
    print "Total squares: " squares
}
' "$input"
