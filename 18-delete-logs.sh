#!/bin/bash 


LOGS_FOLDER="/home/ec2-user/shell-script"

LOG_FILES=$(find $LOGS_FOLDER -name "*.log" -mtime +14)

echo "Old log files: $LOG_FILES"
