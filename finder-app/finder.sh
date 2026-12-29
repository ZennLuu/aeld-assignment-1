#!/bin/sh

filesdir=$1
searchstr=$2

if [ "$#" -ne 2 ];
then
    echo "Error: Filesdir and search string must be set."
    exit 1
fi

if [ ! -d "$filesdir" ];
then
    echo "Error: "$filesdir" is not a directory."
    exit 1
fi

filescount=$(find "$filesdir" -type f | wc -l)
matchcount=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $filescount and the number of matching lines are $matchcount"