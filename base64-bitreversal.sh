#!/usr/bin/env bash
hex=$(echo "$1" | base64 -d | xxd -p -c0)
if [[ "$hex" == "" ]]; then
	read -p "enter base64: " base64a
	hex=$(echo "$base64a" | base64 -d | xxd -p -c0)
	ascii_armor="$1"
else
	ascii_armor="$2"
fi
echo "$hex" | sed 's/../& /g' | while read -d ' ' b; do
	n=$((16#$b))
	rev=0
	for ((i=0; i<8; i++)); do
		rev=$(( (rev << 1) | (n & 1) ))
		n=$(( n >> 1 ))
	done
	if [[ "$ascii_armor" == "--ascii-armor"  || "$ascii_armor" == "-a" ]]; then
		armored=$(echo "$rev" | base64)
		printf "\\$(printf '%03o' $armored)"
	else
		printf "\\$(printf '%03o' $rev)"
	fi
done
echo
