#!/bin/sh

. "./scripts/utils.sh"

mkdir "directory"
writeFile "directory/text.txt" "hello"
readFile "directory/text.txt"

if testForDir "directory"; then echo "dir test passed"; else return 1; fi
if testForFile "directory/text.txt"; then echo "file test passed"; else return 1; fi

if deleteFile "directory/text.txt"; then echo "file delete passed"; else return 1; fi
if deleteDir "directory"; then echo "dir delete passed"; else return 1; fi


