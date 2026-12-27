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

sudo apt upgrade -y

sudo apt full-upgrade -y

#####################################################################
sudo apt dist-upgrade -y

#####################################################################
command -v snap >/dev/null || sudo apt install -y snapd

command -v flatpak >/dev/null || sudo apt install -y flatpak

command -v fwupdmgr >/dev/null || sudo apt install -y fwupd

#####################################################################
sudo systemctl enable --now snapd apparmor

sudo snap wait system seed.loaded

#####################################################################
sudo snap refresh -y

sudo flatpak update -y

#####################################################################
sudo fwupdmgr refresh -y

sudo fwupdmgr update -y

#####################################################################
sudo apt clean -y

sudo apt autoremove -y

#####################################################################
echo ""
read -r -p "Do you want to restart the computer now? (y/N): " answer

#####################################################################
if [[ "$answer" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    echo "Restarting..."
    sudo reboot
else
    echo "Restart canceled."
    sleep 3
    exit
fi
