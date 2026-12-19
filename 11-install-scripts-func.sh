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

dnf list installed mysql 
if [ $? -ne 0 ]
then
    dnf install mysql -y 
    if [ $? -ne 0 ]
    then
        echo -e "Installing Mysql ... $R Failure $N"
        exit 1
    else
        echo -e "Installing Mysql ... $G Success $N"
    fi 
else
    echo -e "Mysql installed ... $Y already $N"
fi 


dnf list installed git 
if [ $? -ne 0 ]
then
    dnf install git -y 
    if [ $? -ne 0 ]
    then
        echo -e "Installing git ... $R Failure $N"
        exit 1 
    else
        echo -e "Installing git ... $G Success $N"
    fi 
else
    echo -e "Git installed ... $Y already $N"
fi 