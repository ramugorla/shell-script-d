#!/bin/bash 

NUMBER1=$1
NUMBER2=$2

SUM=$(( $NUMBER1 + $NUMBER2 ))

echo "Sum of two numbers :: $SUM"



#conditions , we has to print if given number is more than 100

NUMBER=$3

if [ $NUMBER -gt 100 ]
then 
    echo "Number is $NUMBER"
else
    echo "Number is Less"
fi 