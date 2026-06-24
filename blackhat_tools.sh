#!/bin/bash

red='\033[1;31m'
green='\033[1;32m'
yellow='\033[1;33m'
blue='\033[1;34m'
reset='\033[0m'

clear

echo -e "${red}=========================================${reset}"
echo -e "${yellow}        BLACKHAT TOOLS SYSTEM           ${reset}"
echo -e "${red}=========================================${reset}"
echo -e "${green}    Kali Linux Tools Linker for Termux   ${reset}"
echo -e "${red}=========================================${reset}"
echo ""

echo -e "${blue}[1]${reset} Update & Upgrade System"
echo -e "${blue}[2]${reset} Install Nmap (Network Scanner)"
echo -e "${blue}[3]${reset} Install Git & Python"
echo -e "${blue}[4]${reset} Exit"
echo ""
read -p "Select an option (1-4): " choice

case $choice in
    1)
        echo -e "${green}[+] Updating and upgrading Termux...${reset}"
        pkg update && pkg upgrade -y
        ;;
    2)
        echo -e "${green}[+] Installing Nmap...${reset}"
        pkg install nmap -y
        ;;
    3)
        echo -e "${green}[+] Installing Git and Python...${reset}"
        pkg install git python -y
        ;;
    4)
        echo -e "${red}[!] Exiting... Goodbye!${reset}"
        exit
        ;;
    *)
        echo -e "${red}[X] Invalid option selected!${reset}"
        ;;
esac
