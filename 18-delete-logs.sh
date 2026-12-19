#!/bin/bash 


LOGS_FOLDER="/home/ec2-user/shell-script"

LOG_FILES=$(find $LOGS_FOLDER -name "*.log" -mtime +14)

#echo "Old log files: $LOG_FILES"

while read -r line
do 
    echo "Deleting Files: $line"
    rm -rf $line
    echo "Deleted Files: $line"
done <<< $LOG_FILES