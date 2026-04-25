#!/bin/bash

# Installing Dependencies
echo "##########################################"
echo "Installing Packages"
echo "##########################################"
sudo apt install unzip > /dev/null
sudo apt update -y > /dev/null
sudo apt install wget unzip apache2 -y > /dev/null
echo

# Start & Enable Service
echo "#############################################"
echo "Start & Enable Apache Service"
echo "#############################################"
sudo systemctl start apache2
sudo systemctl enable apache2
echo

# Creating Temp Directory
echo "#############################################"
echo "Starting Artifact Deployment"
echo "#############################################"
mkdir -p /tmp/webfiles
cd /tmp/webfiles
echo

wget https://www.tooplate.com/zip-templates/2098_health.zip > /dev/null
unzip 2098_health.zip > /dev/null
sudo cp -r 2098_health/* /var/www/html/

# Bounce Service
echo "#############################################"
echo "Restarting Apache"
echo "#############################################"
sudo systemctl restart apache2
echo

# Clean Up
echo "#############################################"
echo "Removing Temporary Files"
echo "#############################################"
rm -rf /tmp/webfiles

sudo systemctl status apache2
apt install net-toolsls /var/www/html/

-----------------------------------------------------------------------------------------
# To Dismantle
# Dismantle.sh

#!bin/bash
sudo systemctl stop apache2
sudo rm -rf /var/www/html/*
sudo apt remove apache2 wget unzip -y

------------------------------------------------------------------------------------------