#!/bin/bash 

USERID=$( id -u )

echo "$USERID"

R="\e[31m"
N="\e[0m"
G="\e[32m"
B="\e[30m"
if [ $USERID -ne 0 ]
then
    echo -e $R "Error:: $N User should have root access to run this cmd"
    exit 1
fi 

echo -e " $B Ramu $N"

dnf install mysql -y 
if [ $? -ne 0 ]
then
    echo -e "Installing Mysql ... $R Failure $N"
else
    echo -e "Installing Mysql ... $G Success $N"
fi 


dnf install git -y 
if [ $? -ne 0 ]
then
    echo -e "Installing Git ... $R Failure $N"
else
    echo -e "Installing Git ... $G Success $N"
fi 