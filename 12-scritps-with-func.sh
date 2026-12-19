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

VALIDATE(){
    if [ $1 -ne 0 ]
    then
        echo -e "Installing $2 ... $R Failure $N"
        exit 1 
    else
        echo -e "Installing $2 ... $G Success $N"
    fi
}

dnf list installed gcc 
if [ $? -ne 0 ]
then 
    dnf install gcc -y 
    VALIDATE $? "gcc"
else
    echo -e "Mysql Installed ... $Y already $N"
fi 

