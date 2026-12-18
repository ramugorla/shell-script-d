#!/bin/bash 

USERID=$( id -u )

echo "$USERID"

if [ $USERID -ne 0 ]
then
    echo "Error:: User should have root access to run this cmd"
    exit 1
fi 

dnf install mysqll -y 