#!/bin/bash 

USERID=$( id -u )

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[37m"

if [ $USERID -ne 0 ]
then 
    echo -e " $R Error: $N User must have root access to run the script"
    exit 1 
fi 

dnf list installed nginx 
if [ $? -ne 0 ]
then
    dnf install nginx -y 
    #systemctl start nginx
    if [ $? -ne 0 ]
    then
        echo -e "Installing nginx ... $R Failure $N"
        exit 1
    else
        echo -e "Installing nginx ... $G Success $N"
    fi 
else
    echo -e "nginx installed ... $Y already $N"
    systemctl start nginx

fi 