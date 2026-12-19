#!/bin/bash 

# for i in {1..5}
# do 
#     echo $i 
# done 


LOGS_FOLDER="/home/ec2-user/shell-script"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP.log"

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

VALIDATE(){
    if [ $1 -ne 0 ]
    then 
        echo -e " $2 ... $R Failed $N"
        exit 1 
    else
        echo -e " $2 ... $G Success $N"
    fi 

}


for package in $@ 
do 
    dnf list installed $package
    if [ $? -ne 0 ]
    then 
        dnf install $package -y  &>>$LOG_FILE_NAME
        VALIDATE $? "Installing $package"
    else
        echo -e "$package installed ... $Y Already $N"
    fi 
done 


