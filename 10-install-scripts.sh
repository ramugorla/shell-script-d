#!/bin/bash 

USERID=$( id -u )

echo "$USERID"

R="\e[31m"
N="\e[0m"

if [ $USERID -ne 0 ]
then
    echo -e $R "Error:: $N User should have root access to run this cmd"
    exit 1
fi 

dnf install mysqll -y 