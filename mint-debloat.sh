#!/bin/bash

sudo echo Please enter your user name
read name
if [ "$name" = "root" ]; then
    path="/root"
else
    path="/home/$name"
fi
echo $path



sudo echo Changing time synchronization program
sudo systemctl disable systemd-timesyncd.service
sudo apt-get install chronyd
sudo systemctl enable chrony

mkdir /home/ayran

echo Debloating.....
sudo apt purge libreoffice-common redshift-gtk seahorse pix simple-scan hexchat thunderbird webapp-manager xfce4-dict thingy rhythmbox mintwelcome firefox firefox-locale-en libreoffice-style-colibre liblibreoffice-java orca warpinator mintupdate sticky blueman-manager system-config-printer -y

echo installing programs that i use
sudo apt install flameshot mousepad cool-retro-term deborphan stacer bleachbit lxterminal lxtask lxtask adb scrcpy pcmanfm audacity exe-thumbnailer pip sct simplescreenrecorder ffmpeg -y 

echo Avoid waiting for the computer to go online on the initialization
sudo systemctl disable NetworkManager-wait-online.service

echo Get rid of snaps
sudo apt purge -y snapd && rm -rf ~/snap && sudo rm -rf /snap && sudo rm -rf /var/snap && sudo rm -rf /var/lib/snapd && sudo apt-mark hold snap

echo Deactivate plymouth boot screen
sudo cp /etc/default/grub /etc/default/grub.bak
echo Backup Created in /etc/default/grub.bak
echo "Modifying GRUB_CMDLINE_LINUX_DEFAULT..."
sudo sed -i 's/^GRUB_CMDLINE_LINUX_DEFAULT=.*/GRUB_CMDLINE_LINUX_DEFAULT="fsck.mode=skip quiet"/' /etc/default/grub
echo "Updating GRUB..."
sudo update-grub

echo Fixing touchpad
sudo apt install xserver-xorg-input-synaptics -y

echo Disabling bluetooth services
sudo systemctl stop bluetooth
sudo systemctl disable bluetooth
sudo apt remove --purge bluetooth bluez blueberry -y

echo Remove CUPS printer service
sudo systemctl stop cups
sudo systemctl disable cups
sudo apt remove --purge cups cups-bsd cups-client cups-common cups-core-drivers cups-daemon cups-ppdc cups-server-common -y




echo Changing default browser...
echo 'echo $1 > /tmp/link.txt' > $path/linex/brovsr.sh
echo 'xfce4-terminal -e "nano /tmp/link.txt"' >> $path/linex/brovsr.sh
echo 'rm /tmp/link.txt' >> $path/linex/brovsr.sh
chmod +x $path/linex/brovsr.sh


echo Clearing cache
sudo apt remove --purge $(deborphan --guess-all)
sudo apt autoremove
