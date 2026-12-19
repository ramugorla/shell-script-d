#!/bin/bash 

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

SOURCE_DIR=$1
DEST_DIR=$2
DAYS=${3:-14}

VALIDATE(){
    echo -e "$R USAGE:: $N sh 19-backup.sh <SOURCE_DIR> <DEST_DIR> <DAYS(Optional)>"
    exit 1 
}

VALIDATE
