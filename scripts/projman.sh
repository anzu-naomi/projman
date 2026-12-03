#!/bin/sh
#just make it, damn you! -anzu

#check if projman configuration exists.
if ! [ -f "${HOME}/.projmanconfig" ] && [ "${1}" = "config" ]; then
	echo "configure projman"
	
else