#!/bin/bash

##########################################################################
﻿# Header:
# Dev Herzz09
# Date 11/25/2026
# Name up.sh

##########################################################################
clear

#####################################################################
echo ""

#####################################################################
sudo apt update -y

sudo apt upgrade -y 2> /dev/null

sudo apt full-upgrade -y 2> /dev/null

#####################################################################
sudo apt clean -y 2> /dev/null

sudo apt autoremove -y 2> /dev/null
#####################################################################
echo ""
read -r -p "Do you want to restart the computer now? (y/N): " answer

#####################################################################
if [ "$answer" == ^[Yy]]; 
then
    echo "Restarting..."
    sudo reboot
else
    echo "Restart canceled."
    sleep 3
    exit
fi
