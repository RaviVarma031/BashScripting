#!bin/bash

echo "Value of 0 is:"
echo $0

echo "Value of 1 is:"
echo $1

echo "Value of 2 is:"
echo $2

echo "Value of 3 is:"
echo $3

-----------------------------------------------------
# when u run the script -- sh 4_args.sh AWS AZURE GCP (Pass the Command line Arguments.)

# u can have  from 0-9 arguments
$0 - THE NAME OF THE BASH SCRIPT
$1-9 - THE FIRST 9 ARGUMENTS OF THE BASH SCRIPTS
we can pass arguments from $1 to $9 in command line.
if u dont pass the arguments the output will be zero.

echo $USER - TO PRINT THE USER NAME
echo $HOSTNAME - TO PRINT THE HOSTNAME
echo $RANDOM - TO PRINT RANDOM NUMBER
--------------------------------------------------------------------------------