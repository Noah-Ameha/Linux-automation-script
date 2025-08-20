#!/bin/bash 

echo "we are going to be installing a few apps, like vlc, discord, brave and obsdian"

sudo apt update && sudo apt upgrade -y


echo "downloading and installing vlc"

sudo apt install -y vlc

echo "downloading and installing telegram"

sudo apt install -y telegram-desktop

echo "downloading and installing brave"


sudo apt install -y curl

sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-core.asc

echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg arch=amd64] https://brave-browser-apt-release.s3.brave.com/ stable main" | \
sudo tee /etc/apt/sources.list.d/brave-browser-release.list

sudo apt update
sudo apt install -y brave-browser


echo "Installing Obsidian"
wget -O obsidian_amd64.deb "$(curl -s https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest | grep browser_download_url | grep amd64.deb | cut -d '"' -f 4)"
sudo apt install -y ./obsidian_amd64.deb
rm obsidian_amd64.deb

echo "Installing Discord"
wget -O discord.deb "https://discord.com/api/download?platform=linux&format=deb"
sudo apt install -y ./discord.deb
rm discord.deb


echo "All done"
