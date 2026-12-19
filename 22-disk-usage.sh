#!/bin/bash 

DISK_USAGE=$(df -hT | grep xfs)

#echo "$DISK_USAGE"

while read -r line
do 
    echo $line 
done <<< $DISK_USAGE