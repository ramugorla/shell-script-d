#!/bin/bash 

USERID=$( id -u )

echo "$USERID"

dnf install mysql -y 