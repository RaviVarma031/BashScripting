#!/bin/bash

echo "Welcome $USER on $HOSTNAME"
echo "################################################################"

FREERAM=$(free -m| grep Mem | awk '{print $4}')
LOAD=`uptime | awk '{print $10}'`
ROOTFREE=$(df -h | grep '/dev/root' | awk '{print $4}' )

echo
echo "################################################################"
echo "Availabe free RAM is $FREERAM "
echo "################################################################"
echo "Current Load Average is $LOAD "
echo "################################################################"
echo "Free Root Partition is $ROOTFREE gb"
echo "################################################################"