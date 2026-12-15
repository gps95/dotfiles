#Full upgrade first
sudo pacman -Syu

packages=(
#Main hyprland and waybar stuff
kitty
wofi
waybar
dunst
hyprpaper

#Main programs
firefox
yazi
thunar
freecad
code
steam #needs multilib: sudo pacman -Sy --needed multilib && sudo pacman -Syu

#Main tools
git
docker
docker-compose
remmina 
bitwarden 
mullvad-vpn

#Useful cli stuff
dust
fastfetch
htop
btop
bluetui
impala
nvim #yazi open menu (yazi.toml) + pi sessions extension
smbclient
#mounts smb as a folder
cifs-utils
tailscale
#for thunar to browse smb:// adresses
gvfs-smb
#fuzzy search
fzf
pandoc
texlive-core

#Fonts
ttf-nerd-fonts-symbols
ttf-iosevka-nerd
)

#Install programs
sudo pacman -Syu --needed "${packages[@]}"

#Add user to docker group(then reset or newgrp docker)
sudo usermod -aG docker $USER