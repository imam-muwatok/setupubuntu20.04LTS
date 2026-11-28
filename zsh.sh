# Ubuntu 20.04

# remove game

# remove all bloatwere

# install aplikasi deb ofline jika puya

===================================================================
REPO BUAYA KLAS
===================================================================


sudo nano /etc/apt/sources.list

deb http://buaya.klas.or.id/ubuntu/ focal main restricted
deb http://buaya.klas.or.id/ubuntu/ focal-updates main restricted
deb http://buaya.klas.or.id/ubuntu/ focal universe
deb http://buaya.klas.or.id/ubuntu/ focal-updates universe
deb http://buaya.klas.or.id/ubuntu/ focal multiverse
deb http://buaya.klas.or.id/ubuntu/ focal-updates multiverse
deb http://buaya.klas.or.id/ubuntu/ focal-backports main restricted universe multiverse
deb http://buaya.klas.or.id/ubuntu/ focal-security main restricted
deb http://buaya.klas.or.id/ubuntu/ focal-security universe
deb http://buaya.klas.or.id/ubuntu/ focal-security multiverse
    
=================================================================== 
COMPOSER
===================================================================  

apt install php7.4-cli

php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"

php -r "if (hash_file('sha384', 'composer-setup.php') === '906a84df04cea2aa72f40b5f787e49f22d4c2f19492ac310e8cba5b96ac8b64115ac402c8cd292b8a03482574915d1a8') { echo 'Installer verified'; } else { echo 'Installer corrupt'; unlink('composer-setup.php'); } echo PHP_EOL;"

php composer-setup.php

php -r "unlink('composer-setup.php');"

sudo mv composer.phar /usr/local/bin/composer

===================================================================
LARAVEL
===================================================================


composer global require laravel/installer



===================================================================
ZCH / OH MY ZCH
===================================================================

- install 

sudo apt install zsh -y


sudo apt install git wget -y
sh -c "$(wget https://raw.githubusercontent.com/robbyrussell/oh-my-zsh/master/tools/install.sh -O -)"

cp ~/.oh-my-zsh/templates/zshrc.zsh-template ~/.zshrc
source ~/.zshrc

===================================================================
VALET NOT FOUND ON ZCH
===================================================================

test -d ~/.composer && bash ~/.composer/vendor/bin/valet install || bash ~/.config/composer/vendor/bin/valet install

===================================================================
EXTRA
===================================================================

sudo apt-get install synaptic
sudo apt install net-tools -y
sudo apt purge ubuntu-web-launchers
sudo apt install vlc
sudo apt install gnome-tweaks
sudo apt install vokoscreen-ng


sudo apt install dconf-editor
path setting = org > gnome > shell > extensions > dash-to-dock

npm install --global yarn

yarn create react-app my-app

sudo yarn global add @vue/cli


===================================================================
CLEAN SYSTEM
===================================================================

- remove falied install
sudo apt-get autoclean

-remove apt-chace
sudo apt-get clean

- remove the unwanted software dependencies
sudo apt-get autoremove

===================================================================
SETUP FIREWALL
===================================================================
sudo ufw status verbo

===================================================================
MICROSOFT FONT
===================================================================

sudo add-apt-repository multiverse
sudo apt update 
sudo apt install ttf-mscorefonts-installer

===================================================================
SCRCPY
===================================================================
- install adb
sudo apt install android-tools-adb android-tools-fastboot 

-install scrcpy
sudo apt install scrcpy	


- how to run, open terminal an write cli

scrcpy

adb devices

adb start-server

adb kill-server


- multiple devices

- cek serial

adb devices

scrcpy -s serial1

- examle serial is M95HACPQFNP5X
scrcpy -s M95HACPQFNP5X

===================================================================
# REMOVE SWAP MEMORY
===================================================================

- First check if swap is enabled:

sudo swapon --show

- If swap is enabled you should see the path to the swap file and its size.

ubuntu@kube03:~$ sudo swapon --show
NAME      TYPE SIZE USED PRIO
/swap.img file 1.9G 4.5M   -2

- You can also check by running the free command:

free -h

- The Swap line should show the total size and how much is used.

ubuntu@kube03:~$ free -h
              total        used        free      shared  buff/cache   available
Mem:          952Mi       211Mi       124Mi       1.0Mi       617Mi       582Mi
Swap:         1.9Gi       4.0Mi       1.9Gi
ubuntu@kube03:~$

- Command to disable Swap:

sudo swapoff -a

- Now remove the Swap file:

sudo rm /swap.img

- Remove following line from /etc/fstab:

/swap.img       none    swap    sw      0       0

- Command to check Swap is disabled:

sudo swapon --show

- There should be no output if it’s disabled.

===================================================================
OBS STUDIO
===================================================================

sudo add-apt-repository ppa:obsproject/obs-studio
sudo apt-get update
sudo apt-get install obs-studio


sudo apt-get remove --autoremove obs-studio

===================================================================
NodeJs NVM
===================================================================

# for bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.1/install.sh | bash

# for zsh
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.1/install.sh | bash

# add path
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

#add this to ~/.bashrc or ~/.zshrc
source ~/.nvm/nvm.sh

#zsh
source ~/.bashrc

#zsh
source ~/.zshrc

# install node latest
nvm install latest

# check list
nvm list-remote

# v22.16.0   (Latest LTS: Jod)
# install version
nvm install v22.16.0

# chage version
nvm use 14.17.1
===================================================================
curl -o- https://githubusercontent.com | bash

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
source ~/.zshrc
nvm install --lts



===================================================================
Pantheon-Tweaks EOS 8
===================================================================


sudo apt install software-properties-common -y
flatpak install flathub io.github.pantheon_tweaks.pantheon-tweaks

===================================================================
TLP ✅
===================================================================


sudo apt install tlp -y
sudo apt install tlp-rdw -y

 sudo tlp start
 #status
 sudo tlp-stat -s

 #config
 sudo tlp-stat -c

 #batteray detail
 sudo tlp-stat -b


===================================================================
Elementary app remove
===================================================================



 sudo apt remove pantheon-mail
 sudo apt remove pantheon.videos
 sudo apt remove pantheon.feedback
 sudo apt remove pantheon.tasks

 if not work change "pantheon." to "pantheon-"

 sudo apt install software-properties-common
 sudo add-apt-repository ppa:philip.scott/pantheon-tweaks
 sudo add-apt-repository --remove ppa:philip.scott/pantheon-tweaks
 sudo apt-get update
 sudo apt-get install pantheon-tweaks
 
 #Cek Shell
 echo $SHELL

===================================================================
Bluetooth
===================================================================

sudo nano /etc/systemd/system/disable-bluetooth-on-boot.service
sudo systemctl enable disable-bluetooth-on-boot.service
sudo systemctl start disable-bluetooth-on-boot.service
sudo systemctl stop disable-bluetooth-on-boot.service
sudo systemctl status disable-bluetooth-on-boot.service

===================================================================
wingpanel-indicator-sysmon ✅
===================================================================
# source
https://github.com/casasfernando/wingpanel-indicator-sysmon
sudo apt install gettext libgtop2-dev libgranite-dev libgtk-3-dev libwingpanel-dev libhandy-1-dev meson valac -y

git clone https://github.com/casasfernando/wingpanel-indicator-sysmon.git
cd wingpanel-indicator-sysmon
mkdir build
cd build
meson setup --prefix=/usr
ninja
sudo ninja install



===================================================================
Sensors
===================================================================

sudo apt-get install lm-sensors

sudo sensors-detect 
# YES for all

# static
sensors

# realtime
watch -n 2 sensors

===================================================================
Cek flac
===================================================================

sudo apt update
sudo apt install sox libsox-fmt-all

# without file txt
find . -name "*.flac" -exec sh -c 'echo -n "{}: "; sox "{}" -n stats 2>&1 | grep "Bit-depth" || echo "N/A"' \;

# with file txt
find . -name "*.flac" -exec sh -c 'echo -n "{}: "; sox "{}" -n stats 2>&1 | grep "Bit-depth" || echo "N/A"' \; > laporan_keaslian_audio.txt

find . -name "*.flac" -exec sh -c '
    file="{}"
    # 1. Ambil data asli dari SoX (Actual)
    actual=$(sox "$file" -n stats 2>&1 | grep -E "Precision|Bit-depth" | awk "{print \$NF}")
    
    # 2. Ambil klaim metadata dari FFprobe (Klaim)
    metadata=$(ffprobe -v error -show_entries stream=bits_per_raw_sample -of default=noprint_wrappers=1:nokey=1 "$file" | head -n 1)
    
    # Fallback jika metadata tidak terbaca angka bits-nya
    if [ -z "$metadata" ] || [ "$metadata" = "N/A" ] || [ "$metadata" = "0" ]; then
        fmt=$(ffprobe -v error -show_entries stream=sample_fmt -of default=noprint_wrappers=1:nokey=1 "$file")
        case "$fmt" in
            s32*) metadata=32 ;;
            s16*) metadata=16 ;;
            *) metadata=24 ;;
        esac
    fi

    # 3. Bandingkan dan beri vonis
    if [ -z "$actual" ]; then
        status="[ERROR/SKIP]"
    elif [ "$metadata" -gt "$actual" ]; then
        status="[PALSU/UPSAMPLED] -> Klaim: ${metadata}-bit | Isi Asli: ${actual}-bit"
    elif [ "$actual" -lt 16 ]; then
        status="[PALSU/TRANSCODED] -> Klaim: ${metadata}-bit | Isi Asli: ${actual}-bit (Bekas MP3)"
    else
        status="[ASLI] -> Klaim: ${metadata}-bit | Isi Asli: ${actual}-bit"
    fi

    echo "$file: $status"
' \; > laporan_keaslian_lengkap.txt


# with base on bit txt
find . -name "*.flac" -exec sh -c '
    bitdepth=$(sox "{}" -n stats 2>&1 | grep "Bit-depth" | awk "{print \$2}")
    if [ "$bitdepth" = "16/16" ]; then
        echo "{}" >> list-16bit.txt
    elif [ "$bitdepth" = "24/24" ]; then
        echo "{}" >> list-24bit.txt
    else
        echo "{}: ${bitdepth:-N/A}" >> list-unknown.txt
    fi
' \;
===================================================================
Dock Elemenary OS 8.0
===================================================================
# mematikan auto start dock
echo "X-GNOME-Autostart-enabled=false" | sudo tee -a /etc/xdg/autostart/io.elementary.desktop.wm.shell.desktop


===================================================================
Yarn
===================================================================
corepack enable
corepack prepare yarn@stable --activate
yarn -v

===================================================================
PNPM
===================================================================
corepack enable
corepack prepare pnpm@latest --activate

===================================================================
Show minimize button EOS 8.0
===================================================================
gsettings set org.pantheon.desktop.gala.appearance button-layout :minimize,maximize,close

===================================================================
Install gh auth dengan apt
===================================================================
# Instalasi GitHub CLI via APT :
sudo apt update && sudo apt install -y curl
sudo mkdir -p -m 755 /etc/apt/keyrings
curl -fsSL https://github.com | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null
sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg

# Instal paket gh:
sudo apt update
sudo apt install -y gh

# Autentikasi Akun dengan gh auth
gh auth login

2E29-D38C


