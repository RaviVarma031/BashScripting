#!/bin/bash

sudo apt install unzip > /dev/null
# Variables
PACKAGE="apache2 wget unzip"
SVC="apache2"
URL="https://www.tooplate.com/zip-templates/2098_health.zip"
ART_NAME="2098_health"
TEMPDIR="/tmp/webfiles"

# Installing Dependencies
echo "##########################################"
echo "Installing Packages"
echo "##########################################"

sudo apt update -y > /dev/null
sudo apt install -y $PACKAGE > /dev/null
echo

# Start & Enable Service
echo "#############################################"
echo "Start & Enable Apache Service"
echo "#############################################"
sudo systemctl start $SVC
sudo systemctl enable $SVC
echo

# Creating Temp Directory
echo "#############################################"
echo "Starting Artifact Deployment"
echo "#############################################"
mkdir -p $TEMPDIR
cd $TEMPDIR
echo

wget $URL > /dev/null
unzip ${ART_NAME}.zip > /dev/null

sudo rm -rf /var/www/html/*
sudo cp -r $ART_NAME/* /var/www/html/

# Bounce Service
echo "#############################################"
echo "Restarting Apache"
echo "#############################################"
sudo systemctl restart $SVC
echo

# Clean Up
echo "#############################################"
echo "Removing Temporary Files"
echo "#############################################"
rm -rf $TEMPDIR

sudo systemctl status $SVC
ls /var/www/html/