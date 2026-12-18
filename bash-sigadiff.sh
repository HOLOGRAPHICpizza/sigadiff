#!/usr/bin/bash

# S I G A  D I F F
#	Peak 15 Labs
#
# Bash Edition

if [ -z "$1" ]
then
        echo "USAGE: $0 HDT-file.txt program-file.xml"
        exit 1
fi

#progSerialTempFile="$(mktemp)"
#HDTSerialTempFile="$(mktemp)"
progSerialTempFile=".prog.tmp"
HDTSerialTempFile=".hdt.tmp"

# get list of serial numbers from program file
#grep SerialNumber "$2" | egrep -o '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' | sort -u > "$progSerialTempFile"
egrep -o '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' "$2" | sort -u > "$progSerialTempFile"

# get list of serial number from HDT file
egrep -o '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' "$1" | sort -u > "$HDTSerialTempFile"

# for each HDT serial number, check if it is in the program file
echo "Serial numbers from HDT file NOT in program file / loop report / barcode worksheet:"
while read -r line; do
	if [ -z "$(grep -o "$line" "$progSerialTempFile")" ]
	then
		# HDT serial is not in the program
		#echo "$line"
		grep "$line" "$1"
	fi
done < "$HDTSerialTempFile"

rm "$progSerialTempFile"
rm "$HDTSerialTempFile"

