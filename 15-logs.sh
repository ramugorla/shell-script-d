#!/bin/bash 

USERID=$( id -u )

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"


if [ $USERID -ne 0 ]
then 
    echo -e " $R Error: $N User must have root access to run the script"
    exit 1 
fi 

LOGS_FOLDER="/home/ec2-user/shell-script"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP.log"

mkdir -p $LOGS_FOLDER

dnf list installed nginx 
if [ $? -ne 0 ]
then
    dnf install nginx -y  &>>$LOG_FILE_NAME
    systemctl start nginx
    if [ $? -ne 0 ]
    then
        echo -e "Installing nginx ... $R Failure $N"
        exit 1
    else
        echo -e "Installing nginx ... $G Success $N"
    fi 
else
    echo -e "nginx installed ... $Y already $N"

fi 
