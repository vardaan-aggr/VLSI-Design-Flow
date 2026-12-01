#!/bin/bash

#this is to check whether the input file is passed
if [ $# -ne 1 ]; then
    exit 1
fi

#this holds the file name passed in the console 
filename="$1"

# this checks wheter such a file exists or not
if [ ! -f "$filename" ]; then
    echo "Error: file $filename does not exist."
    exit 1
fi

# this is the whole logical block of the code

data=$(< "$filename")

numlines=$(awk 'END { print NR }' "$filename")


wordcount=$(printf "%s" "$data" | wc -w)


charcount=$( printf "%s" "$data" | tr -d ' \n\r' | wc -m)

longestword=""
shortestword=""

for word in $data
do
    if [ -z "$longestword" ] || [ ${#word} -gt ${#longestword} ]; then
        longestword="$word"
    fi
    if [ -z "$shortestword" ] || [ ${#word} -lt ${#shortestword} ]; then
        shortestword="$word"
    fi
done

# these all are the statments that print in the terminal

echo "Total Words :       $wordcount"
echo "Total Lines :       $numlines"
echo "Total Characters :  $charcount"
echo ""
echo "Longest Word :      $longestword"
echo "Shortest Word :     $shortestword"
echo ""
echo "Prepared by : Vardaan Aggarwal"
echo "Roll Number : 2024602"
