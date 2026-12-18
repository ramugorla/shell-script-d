#!/bin/bash 

echo "All varaibles passed:: $@"
echo "Number of varaibles passed:: $#"
echo "Current script name :: $0"
echo "Present working Dir:: $PWD"
echo "Current script User:: $USER"
echo "user home dir:: $HOME"
echo "Process ID of current script:: $$"
sleep 100 &
echo "Process ID of cmd running in background:: $!"
echo "Exit status of last cmd:: $?"
ps -ef | grep sleep 