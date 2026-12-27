#!/bin/sh
inputFile="${1:-input.txt}"

awk '
{
    for (column = 1; column <= length($0); column++)
        if (substr($0, column, 1) == "#") {
            grid[NR, column] = 1

            # part 1: the #s of each row
            rowHashCount[NR]++
            rowHashColumn[NR, rowHashCount[NR]] = column

            # part 2: every # in one flat list
            totalHashes++
            hashRow[totalHashes] = NR
            hashColumn[totalHashes] = column
        }
}
END {
    # part 1
    uprightSquares = 0
    for (row = 1; row <= NR; row++)
        for (left = 1; left <= rowHashCount[row]; left++)
            for (right = left + 1; right <= rowHashCount[row]; right++) {
                leftColumn = rowHashColumn[row, left]
                rightColumn = rowHashColumn[row, right]
                sideLength = rightColumn - leftColumn
                bottomRow = row + sideLength
                # print "row " row ": columns " leftColumn " and " rightColumn ", side length = " sideLength
                if (((bottomRow, leftColumn) in grid) && ((bottomRow, rightColumn) in grid))
                    uprightSquares++
            }
    print "Total squares: " uprightSquares

    # part 2:  at any angle so vector 
    sidesFound = 0
    for (first = 1; first <= totalHashes; first++)
        for (second = first + 1; second <= totalHashes; second++) {

            # the step from the first # to the second #
            rowStep = hashRow[second] - hashRow[first]
            columnStep = hashColumn[second] - hashColumn[first]

            # turn counterclockwise 
            turnedRowStep = -columnStep
            turnedColumnStep = rowStep

            # coordinates of the other two corners
            thirdRow = hashRow[first] + turnedRowStep
            thirdColumn = hashColumn[first] + turnedColumnStep

            fourthRow = hashRow[second] + turnedRowStep
            fourthColumn = hashColumn[second] + turnedColumnStep

            if (((thirdRow, thirdColumn) in grid) && ((fourthRow, fourthColumn) in grid))
                sidesFound++
        }

    # 2 of the 4 sides  witll match so divide by 2 
    print "Part 2: " sidesFound / 2
}
' "$inputFile"
