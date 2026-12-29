#!/bin/bash

##########################################################################
﻿# 0.0 | Header:
# Dev: Herzz09
# Date: 11/25/2026
# Name: up.sh

#############################################################>
# 1.0. | Initial commands
clear
echo 

#############################################################>
# 2.0. | Update and upgrade
sudo apt update 
sudo apt full-upgrade -y 

#############################################################>
# 3.0. | Systemctl commands
sudo systemctl enable --now snapd apparmor
sudo systemctl enable --now snapd.socket

#############################################################>
# 4.0. | Installs

#############################################################>
# 4.1. | Install snap
command -v snap >/dev/null || sudo apt install -y snapd
sudo snap wait system seed.loaded 
sudo snap refresh 

#############################################################>
# 4.2. | Install flatpak
command -v flatpak >/dev/null || sudo apt install -y flatpak
flatpak update -y

#############################################################>
# 4.3. | Install fwup
command -v fwupdmgr >/dev/null || sudo apt install -y fwupd
sudo fwupdmgr refresh 
sudo fwupdmgr update -y

#############################################################>
# 5.0. | Clean commands
sudo apt autoremove -y
sudo apt clean 

#############################################################>
# 6.0. | Question if you want restart
echo
while true; do
    read -r -p "Do you want to restart the computer now? (Y/n) " answer

#############################################################
# 7.0. | Case for each response 
    case "$answer" in
        [Yy])
            echo "Restarting..."
            echo
            sudo reboot
            break
            ;;
        [Nn])
            echo "Restart skipped."
            echo 
            sleep 3
            break
            ;;
    esac
done
