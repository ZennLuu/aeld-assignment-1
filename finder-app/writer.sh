#!/bin/sh

writefile=$1
writestr=$2

if [ "$#" -ne 2 ];
then
    echo "Error: File path and content must be set."
    exit 1
fi

filedir=$(dirname "$writefile")
mkdir -p "$filedir"

touchstatus=$(touch "$writefile")

if [ -n "$touchstatus" ];
then
    echo "Error: Could not create file "$writefile"."
    exit 1
fi

echo "$writestr" > "$writefile"