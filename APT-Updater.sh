#!/bin/bash
sleep 1
echo "This is the APT Autoupdater script, it will help update the system via the terminal(God why did I make this?)"
sleep 1
echo "First, let's give the program sudo permissions to run the necessary commands. You will be prompted to enter your password."
sudo -v 
if ! command -v apt-fast &> /dev/null; then
    read -p "Do you want to install APT-FAST? (y/n, Default is y): " install_apt_fast
    if [[ "$install_apt_fast" == "y" || "$install_apt_fast" == "Y" || -z "$install_apt_fast" ]]; then
        echo "Installing APT-FAST..."
        sleep 1
        sudo add-apt-repository ppa:apt-fast/stable && sudo apt update && sudo apt install apt-fast -y
    else
        echo "Continuing without installing APT-FAST. You can install it later if you change your mind."
    fi
fi
echo "Please choose desired method of update and upgrade:"
echo "1.Upgrade via APT(Regular)"
echo "2.Upgrade via APT with autoremove and autoclean(Recommended)"
echo "3.Upgrade via APT-FAST(Requires APT-FAST to be installed)"
echo "4.Upgrade via APT-FAST with autoremove and autoclean(Requires APT-FAST to be installed, Recommended)"
read -p "Enter the number corresponding to your choice(Default is 2): " cx
if [[ -z "$cx" ]]; then
    cx=2
fi
case $cx in
    1)
        echo "You have chosen to upgrade via APT(Regular)"
        sleep 1
        sudo apt update && sudo apt upgrade -y
        ;;
    2)
        echo "You have chosen to upgrade via APT with autoremove and autoclean(Recommended)"
        sleep 1
        sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y && sudo apt autoclean -y
        ;;
    3)
        echo "You have chosen to upgrade via APT-FAST(Requires APT-FAST to be installed)"
        sleep 1
        sudo apt-fast update && sudo apt-fast upgrade -y
        ;;
    4)
        echo "You have chosen to upgrade via APT-FAST with autoremove and autoclean(Requires APT-FAST to be installed, Recommended)"
        sleep 1
        sudo apt-fast update && sudo apt-fast upgrade -y && sudo apt autoremove -y && sudo apt autoclean -y
        ;;
    *)
        echo "Invalid choice, defaulting to option 2: Upgrade via APT with autoremove and autoclean(Recommended)"
        sleep 1
        sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y && sudo apt autoclean -y
        ;;
esac
sleep 2
read -p "Do you want to update flatpak applications as well? (y/n, Default is y): " fp
if [[ "$fp" == "y" || "$fp" == "Y" || -z "$fp" ]]; then
    echo "Updating flatpak applications..."
    sleep 1
    flatpak update -y
else
    echo "Skipping flatpak application updates."
fi
sleep 2
read -p "Do you want to update snap applications as well? (y/n, Default is y): " sp
if [[ "$sp" == "y" || "$sp" == "Y" || -z "$sp" ]]; then
    echo "Updating snap applications..."
    sleep 1
    sudo snap refresh
else
    echo "Skipping snap application updates."
fi
echo "System Upgrade is complete! Enjoy!"
sleep 1
exit 0