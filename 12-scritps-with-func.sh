#!/bin/bash 

USERID=$( id -u )

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[37m"

if [ $? -ne 0 ]
then 
    echo -e " $R Error: $N User must have root access to run the script"
    exit 1 
fi 

