#!/bin/bash 

DISK_USAGE=$(df -hT | grep xfs)

#echo "$DISK_USAGE"

while read -r line
do 
    echo ( $line | cut -d " " f6 | awk -F " " '{print $NF}') 
done <<< $DISK_USAGE