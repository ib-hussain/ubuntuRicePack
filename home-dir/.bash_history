sudo apt install git
sudo passwd
passwd
sudo apt install git
git clone https://github.com/ib-hussain/ubuntuRicePack
grub-mkconfig -o /boot/grub/grub.cfg 
sudo grub-mkconfig -o /boot/grub/grub.cfg 
nano --version
clear
sudo nano /etc/fstab 
grub-mkconfig -o /boot/grub/grub.cfg 
sudo grub-mkconfig -o /boot/grub/grub.cfg 
exit
sudo apt install wget
htop 
btop
proc-tree
ps -p 31992 -u
kill 31992
sudo kill 31992
clear
sudo apt install wget
ps -fp 31992
sudo kill 31992
ps aux | grep -E 'apt|dpkg' | grep -v grep
ps -fp 31992
sudo apt install wget
sudo kill -9 31992
ps -fp 31992
sudo apt install wget
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install ./google-chrome-stable_current_amd64.deb 
exit
ls
lsblk
cls
clear
lsblk -f
cat installation/etc-fstab 
cls
clear
ls installation/
cat installation/etc-default-grub 
sudo nano /etc/default/grub
sudo cat installation/etc-default-grub > /etc/default/grub
sudo cat installation/etc-default-grub | sudo tee /etc/default/grub
cls
clear
ls installation/
clear
nano installation/etc-grub.d-10_linux 
nano -n installation/etc-grub.d-10_linux 
nano installation/etc-grub.d-10_linux 
nano -l installation/etc-grub.d-10_linux 
sudo nano -l /etc/grub.d/10_linux
cat  installation/etc-grub.d-10_linux | sudo tee /etc/grub.d/10_linux
clear
sudo chown ibrahim:ibrahim -R .
bash tests/validate-rice-product.sh
bash ./install-rice.sh -help
bash ./install-rice.sh --help
bash ./install-rice.sh --host ibLaptop --repair-pass 
ls
nano scripts/1
nano scripts/01-install-packages.sh 
nano scripts/00-common.sh 
nano scripts/02-restore-themes-and-configs.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
ls scripts/
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/02-restore-themes-and-configs.sh 
nano scripts/00-common.sh 
nano scripts/01-install-packages.sh 
nano scripts/03-setup-terminal.sh 
nano install-rice.sh 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
bash  scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
clear
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
cat install-rice.sh 
cat scripts/00-common.sh 
reboot
bash  scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
clear
nano scripts/00-common.sh 
./install-rice.sh --host ibLaptop --repair-pass 
cat install-rice.sh 
cat scripts/00-common.sh 
reboot
sudo apt install arch-install-scripts
sudo apt autoremove
ls /
ls /mnt/
sudo mount /dev/sdb4 /mnt/
sudo mount /dev/sdb2 /mnt/boot/
swapon /dev/sdb3
sudo swapon /dev/sdb3
lsblk 
sudo ls /mnt/etc/ | head -20
sudo blkid /dev/sdb5
lsblk -f
sudo nano /etc/fstab 
sudo mkdir -p /mnt/boot/efi
sudo mount /dev/sdb2 /mnt/boot/efi
systemctl daemon-reload
lsblk
cat /etc/fstab 
cls
sudo mount --bind /dev /mnt/dev
sudo mount --bind /proc /mnt/proc
sudo mount --bind /sys /mnt/sys
sudo mount --bind /run /mnt/run
sudo mount --bind /tmp /mnt/tmp
sudo chroot /mnt /bin/bash
sudo umount /mnt/dev
sudo umount /mnt/proc
sudo umount /mnt/sys
sudo umount /mnt/run
sudo umount /mnt/tmp  # if you mounted it
exit
grub-mkconfig -o /boot/grub/grub.cfg
sudo grub-mkconfig -o /boot/grub/grub.cfg
nano scripts/00-common.sh 
bash  scripts/00-common.sh 
nano scripts/00-common.sh 
clear
nano scripts/00-common.sh 
cat install-rice.sh 
cat scripts/00-common.sh 
reboot
cat scripts/00-common.sh 
cat install-rice.sh 
clear
cat scripts/01-install-packages.sh 
clear
nano -l scripts/01-install-packages.sh 
cat scripts/03-setup-terminal.sh 
clear
cat install-rice.sh 
cat scripts/00-common.sh 
clear
nano -l scripts/03-setup-terminal.sh 
bash -n scripts/03-setup-terminal.sh
cat scripts/08-finalize-desktop.sh 
source ~/.bashrc 
nano scripts/08-finalize-desktop.sh 
bash -n scripts/08-finalize-desktop.sh 
./install-rice.sh --host ibLaptop --repair-pass 
tree -L 2 .
tree -L 2 configs/
cat configs/extensions/extension-list.txt 
ls -la ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/
ls -la ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/
cat ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/metadata.json
cat ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/metadata.json
find ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/ -type f
find ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/ -type f
gnome-shell --version
grep -r "shell-version" ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/metadata.json
grep -r "shell-version" ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/metadata.json
journalctl -f -o cat /usr/bin/gnome-shell | grep -i "rice-dock\|rice-top-bar"
gnome-extensions enable rice-dock@ib-hussain
gnome-extensions enable rice-top-bar@ib-hussain
gnome-extensions enable start-overlay-in-application-view@Hex_cz
gnome-extensions list --enabled
ls ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/extension.js
ls ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/main.js
ls ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/stylesheet.css
rm -rf ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain
cp -r ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain ~/.local/share/gnome-shell/extensions/
rm -rf ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain
cp -r ~/ubuntuRicePack/configs/extensions/rice-top-bar@ib-hussain ~/.local/share/gnome-shell/extensions/
rm -rf ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz
ls -la ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/
ls -la ~/ubuntuRicePack/configs/extensions/rice-top-bar@ib-hussain/
cat ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/metadata.json
ls scripts/
cat scripts/04-setup-extensions.sh 
cls
gsettings get org.gnome.shell disable-user-extensions
gsettings set org.gnome.shell disable-user-extensions false
exit
cp -r ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain ~/.local/share/gnome-shell/extensions/
rm -rf ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain
cp -r ~/ubuntuRicePack/configs/extensions/rice-top-bar@ib-hussain ~/.local/share/gnome-shell/extensions/
ls -la ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/
ls -la ~/ubuntuRicePack/configs/extensions/rice-top-bar@ib-hussain/
cat ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/metadata.json
ls scripts/
gsettings get org.gnome.shell disable-user-extensions
gsettings set org.gnome.shell disable-user-extensions false
gnome-extensions list
gnome-extensions disable ubuntu-appindicators@ubuntu.com
gnome-extensions disable ubuntu-dock@ubuntu.com
gnome-extensions disable tiling-assistant@ubuntu.com
gnome-extensions list --enabled
ls -ld ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain
cat README.md 
rm -rf ~/.cache/gnome-shell
cat scripts/04-setup-extensions.sh 
journalctl --user -b --no-pager | grep -iE 'rice-dock|rice-top-bar|gnome-shell.*extension' | tail -50
journalctl --user -b -1 --no-pager | grep -iE 'rice-dock|rice-top-bar|gnome-shell.*extension' | tail -50
journalctl -b -e -t gnome-shell | grep -iE 'rice-dock|rice-top-bar' | tail -50
journalctl -b -1 -e -t gnome-shell | grep -iE 'rice-dock|rice-top-bar' | tail -50
nano ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/metadata.json
cat  ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/metadata.json
nano ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/metadata.json
mkdir -p ~/.local/share/glib-2.0/schemas
cp ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/schemas/org.gnome.shell.extensions.dash-to-dock.gschema.xml ~/.local/share/glib-2.0/schemas/
cp ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/schemas/org.gnome.shell.extensions.hidetopbar.gschema.xml ~/.local/share/glib-2.0/schemas/
glib-compile-schemas ~/.local/share/glib-2.0/schemas/
cd /tmp
curl -fLO "https://extensions.gnome.org/download-extension/start-overlay-in-application-view@Hex_cz.shell-extension.zip?shell_version=50"
unzip -o "start-overlay-in-application-view@Hex_cz.shell-extension.zip?shell_version=50" -d start-overlay-extracted
ls
unzip -o start-overlay-in-application-view@Hex_cz.shell-extension.zip -d start-overlay-extracted
rm -rf ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz
cp -r start-overlay-extracted ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz
ls ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz/metadata.json
cat ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz/metadata.json
gnome-extensions enable rice-dock@ib-hussain
gnome-extensions enable rice-top-bar@ib-hussain
gnome-extensions enable start-overlay-in-application-view@Hex_cz
gnome-extensions info rice-dock@ib-hussain
gnome-extensions info rice-top-bar@ib-hussain
gnome-extensions info start-overlay-in-application-view@Hex_cz
cls
exit
cls
exit
nano ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/metadata.json
nano ~/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/metadata.json
cd ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/schemas
cd ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/schemas
glib-compile-schemas .
ls -l ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/schemas/gschemas.compiled
ls -l ~/.local/share/gnome-shell/extensions/rice-top-bar@ib-hussain/schemas/gschemas.compiled
ls ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz
cd ~/.local/share/gnome-shell/extensions/start-overlay-in-application-view@Hex_cz
mv start-overlay-extracted/* .
rmdir start-overlay-extracted
ls
ls
gnome-extensions enable rice-dock@ib-hussain
gnome-extensions enable rice-top-bar@ib-hussain
gnome-extensions info  rice-dock@ib-hussain
gnome-extensions info  rice-top-bar@ib-hussain
journalctl --user -b | grep -iE 'rice-dock|rice-top-bar|start-overlay' | tail -50
bash scripts/04-setup-extensions.sh --state-only
gnome-extensions list --enabled
cls
exit
cls
lsblk
ls /DataDrive/
cd /DataDrive/IbrahimBackup/
ls
cat env_vars.txt 
python --version
which python
exit
ls
cat env_vars.txt 
python --version
which python
journalctl -b -1
journalctl -b -1 -r
cls
exit
cls
ubuntu-screen-freeze.logs
touch ubuntu-screen-freeze.logs
nano ubuntu-screen-freeze.logs 
touch ubuntu-screen-freeze.logs
nano ubuntu-screen-freeze.logs 
cls
lsblk
cd /run/media/ibrahim/
cd Ventoy/cd/
ls
cd ..
mkdir ~/CD-drivers/
cp cd/* ~/CD-drivers/
cp -r -a cd/* ~/CD-drivers/
exit
touch ubuntu-screen-freeze.logs
nano ubuntu-screen-freeze.logs 
touch ubuntu-screen-freeze.logs
nano ubuntu-screen-freeze.logs 
lsblk
cd /run/media/ibrahim/
cd Ventoy/cd/
cd ..
mkdir ~/CD-drivers/
cp cd/* ~/CD-drivers/
cp -r -a cd/* ~/CD-drivers/
exit
sudo ip link set wl01 up      
sudo ip link set wlo1 up      
ping google.com
cd ~/CD-drivers/
ls TL-WN725N/
cd TL-WN725N/
cd Linux\ Driver/
pwd
cd ~/Downloads/
cd CD-drivers/TL-WN725N/Linux\ Driver/
unzip TP-Link_Driver_Linux_series7_beta.zip .
unzip TP-Link_Driver_Linux_series7_beta.zip 
nano readme_beta.txt 
rm readme_beta.txt rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip Installation\ Guide\ for\ Linux.pdf 
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta/
unzip TP-Link_Driver_Linux_series7_beta.zip -d TP-Link_Driver_Linux_series7_beta/
cd TP-Link_Driver_Linux_series7_beta/
cls
ls
cd ~/CD-drivers/
ls TL-WN725N/
cd TL-WN725N/
cd Linux\ Driver/
pwd
cd ~/Downloads/
cd CD-drivers/TL-WN725N/Linux\ Driver/
unzip TP-Link_Driver_Linux_series7_beta.zip .
unzip TP-Link_Driver_Linux_series7_beta.zip 
nano readme_beta.txt 
rm readme_beta.txt rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip Installation\ Guide\ for\ Linux.pdf 
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta/
unzip TP-Link_Driver_Linux_series7_beta.zip -d TP-Link_Driver_Linux_series7_beta/
cd TP-Link_Driver_Linux_series7_beta/
unzip TP-Link_Driver_Linux_series7_beta/rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip -d TP-Link_Driver_Linux_series7_beta/rtl8188EUS_linux
cd TP-Link_Driver_Linux_series7_beta/rtl8188EUS_linux/
make -j$(nproc)
cd ../../
rm rtl8188EUS_linux
rm -rf rtl8188EUS_linux
ls
make
cd ..
rm -rf rtl8188EUS_linux_v5.2.2.4_25483.20171222
unzip rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip 
cls
cd rtl8188EUS_linux_v5.2.2.4_25483.20171222/
make clean
make 
cd (pwd)../ 
cd '($pwd)../../' 
cd ../../../
mv Linux\ Driver/ LinuxDriver
exit
rm readme_beta.txt rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip Installation\ Guide\ for\ Linux.pdf 
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta/
unzip TP-Link_Driver_Linux_series7_beta.zip -d TP-Link_Driver_Linux_series7_beta/
cd TP-Link_Driver_Linux_series7_beta/
ls
cd ~/CD-drivers/
ls TL-WN725N/
cd TL-WN725N/
cd Linux\ Driver/
pwd
cd ~/Downloads/
cd CD-drivers/TL-WN725N/Linux\ Driver/
unzip TP-Link_Driver_Linux_series7_beta.zip .
unzip TP-Link_Driver_Linux_series7_beta.zip 
nano readme_beta.txt 
rm readme_beta.txt rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip Installation\ Guide\ for\ Linux.pdf 
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta
unzip TP-Link_Driver_Linux_series7_beta.zip TP-Link_Driver_Linux_series7_beta/
unzip TP-Link_Driver_Linux_series7_beta.zip -d TP-Link_Driver_Linux_series7_beta/
cd TP-Link_Driver_Linux_series7_beta/
unzip TP-Link_Driver_Linux_series7_beta/rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip -d TP-Link_Driver_Linux_series7_beta/rtl8188EUS_linux
cd TP-Link_Driver_Linux_series7_beta/rtl8188EUS_linux/
cd ../../
rm rtl8188EUS_linux
rm -rf rtl8188EUS_linux
ls
make
cd (pwd)../ 
cd '($pwd)../../' 
cd ../../../
mv Linux\ Driver/ LinuxDriver
cd TP-Link_Driver_Linux_series7_beta
rm rtl8188EUS_linux_v5.2.2.4_25483.20171222
rm -rf rtl8188EUS_linux_v5.2.2.4_25483.20171222
unzip rtl8188EUS_linux_v5.2.2.4_25483.20171222.zip 
cd rtl8188EUS_linux_v5.2.2.4_25483.20171222/
sudo apt update 
sudo apt install build-essentials
sudo apt install build-
gcc --version
make 
ls -lf include/drv_types*
sudo apt install git build-essential dkms
cd ../
git clone https://github.com
git clone https://github.com/aircrack-ng/rtl8188eus.git
cd rtl8188eus/
make clean
make -j$(nproc)
sudo modprobe -r r8188eu   # or rtl8188eus, 8188eu, etc.
sudo modprobe -r r8188eu  
sudo modprobe --help
sudo apt install linux-firmware
sudo modprobe rtl8xxxu
sudo modprobe -r r8188eu s  # or rtl8188eus, 8188eu, etc.
sudo modprobe -r r8188eus  # or rtl8188eus, 8188eu, etc.
sudo modprobe -r 8188eu  
cat /proc/version
nmcli device wifi connect "Ibrahim_36" password "353F2F18" ifname wlxc03a55ef990f
nmcli device wifi list ifname wlxc03a55ef990f
ip link set wlo1 down
ip addr show wlxc03a55ef990f
sudo ip link set wlo1 up
sudo ip link set wlo1 down
ping 8.8.8.8
nmcli device disconnect wlo1
sudo systemctl restart NetworkManager
ping google.com
nmcli device connect wlo1
nmcli con up Ibrahim_36
ip linl
ip link
nmcli device status
cd ..
cls
cd /DataDrive/IbrahimBackup/
ls
cat env_vars.txt 
python --version
which python
exit
ls
cat env_vars.txt 
python --version
which python
journalctl -b -1
journalctl -b -1 -r
exit
ubuntu-screen-freeze.logs
touch ubuntu-screen-freeze.logs
nano ubuntu-screen-freeze.logs 
sudo apt install net-tools
ping localhost
ip link show wlo1
ping google.com
ipconfig -a
ifconfig -a
ip link show
sudo apt install speedtest-cli
sudo ip link set wlo1 up
ip link -a
sudo ip link set wlo1 down
cls
sudo ip link set wlxc03a55ef990f up
speedtest-cli
ip link 
cp ~/ubuntuRicePack/ .
cp -r ~/ubuntuRicePack/ .
ls -lf
mkdir -r -p ubuntuRicePack
mkdir  -p ubuntuRicePack
sudo mkdir  -p ubuntuRicePack
cp -r ~/ubuntuRicePack/ .
ls -lf
mkdir -r -p ubuntuRicePack
mkdir  -p ubuntuRicePack
sudo mkdir  -p ubuntuRicePack
umount /dev/sda2 /Windows 
cd ~
sudo umount /dev/sda2 /Windows 
sudo mount /dev/sda2 /Windows 
sudo umount /dev/sdb1 /DataDrive 
sudo mount /dev/sdb1 /DataDrive 
lsblk
cls
cat /etc/fstab 
reboot
exit
sudo rm bg.png 
exit
reboot
sudo systemctl edit ollama.service
systemctl show ollama -p User
cat /etc/systemd/system/ollama.service.d/override.conf
sudo chown -R ollama:ollama /DataDrive/Games/AI/blobs/
sudo chown -R ollama:ollama /DataDrive/Games/AI/manifests/
ls /usr/share/ollama/.ollama/models
ls /var/lib/ollama/.ollama/models
ls /var/lib/ollama/
sudo cp -rn /usr/share/ollama/.ollama/models/blobs /DataDrive/Games/AI/
sudo cp -rn /usr/share/ollama/.ollama/models/manifests/ /DataDrive/Games/AI/
sudo systemctl daemon-reload
sudo systemctl restart ollama
curl http://127.0.0.1:11434/api/tags
echo 'export OLLAMA_MODELS=/DataDrive/Games/AI' >> ~/.bashrc
nano ~/.bashrc 
cls
exit
exit
journalctl b -1 -r
journalctl -b -1 -r
cls
cat .bt-connect.sh 
mkdir  -p ubuntuRicePack
sudo mkdir  -p ubuntuRicePack
umount /dev/sda2 /Windows 
cd ~
sudo umount /dev/sda2 /Windows 
sudo mount /dev/sda2 /Windows 
sudo umount /dev/sdb1 /DataDrive 
sudo mount /dev/sdb1 /DataDrive 
lsblk
cat /etc/fstab 
reboot
sudo rm bg.png 
reboot
sudo systemctl edit ollama.service
systemctl show ollama -p User
cat /etc/systemd/system/ollama.service.d/override.conf
sudo chown -R ollama:ollama /DataDrive/Games/AI/blobs/
sudo chown -R ollama:ollama /DataDrive/Games/AI/manifests/
ls /usr/share/ollama/.ollama/models
ls /var/lib/ollama/.ollama/models
ls /var/lib/ollama/
sudo cp -rn /usr/share/ollama/.ollama/models/blobs /DataDrive/Games/AI/
sudo cp -rn /usr/share/ollama/.ollama/models/manifests/ /DataDrive/Games/AI/
sudo systemctl daemon-reload
sudo systemctl restart ollama
curl http://127.0.0.1:11434/api/tags
echo 'export OLLAMA_MODELS=/DataDrive/Games/AI' >> ~/.bashrc
nano ~/.bashrc 
journalctl b -1 -r
journalctl -b -1 -r
cat bt-connect.desktop 
./.bt-connect.sh 
nano .bt-connect.sh 
cat -n .bt-connect.sh 
uname -r
lsusb | grep -i -E "csr|barrot|0a12"
nano .tmp
mv .tmp .tmp.sh
chmod +x .tmp.sh 
./.tmp.sh 
echo auto | sudo tee /sys/bus/usb/devices/<the-path-you-found>/power/control
echo auto | sudo tee /sys/bus/usb/devices//sys/bus/usb/devices/1-3/power/control
echo auto | sudo tee /sys/bus/usb/devices/1-3/power/control
bluetoothctl
sudo dmesg
dmesg | grep -i -A2 "barrot\|CSR:"
sudo dmesg | grep -i -A2 "barrot\|CSR:"
clks
bluetoothctl devices Paired
sudo pactl list sinks short
sudo apt install pulseaudio-utils
pactl list sinks short
wpctl status
wpctl status | grep blue
apt list --installed 2>/dev/null | grep -i "libspa-0.2-bluetooth\|pipewire-bluetooth"
sudo apt install libspa-0.2-bluetooth
systemctl --user restart wireplumber pipewire pipewire-pulse
bluetoothctl disconnect 41:42:34:F9:E0:68
wpctl status 
sudo lsusb | grep -i "0a12\|csr"
sudo rfkill list
systemctl status bluetooth --no-pager
bluetoothctl pair 41:42:34:F9:E0:68
bluetoothctl connect 41:42:34:F9:E0:68 && echo '      command complete' && wpctl status | grep -i blue
sudo dmesg -C
bluetoothctl connect 41:42:34:F9:E0:68
hciconfig -a
sudo dmesg | grep -iE "hci0|bluetooth|btusb"
wpctl status | grep -i blue
bluetoothctl list
cls
bluetoothctl 
exit
sudo chown ibrahim:ibrahim -R .
exit
sudo umount /dev/sda2 /Windows 
sudo mount /dev/sda2 /Windows 
sudo umount /dev/sdb1 /DataDrive 
sudo mount /dev/sdb1 /DataDrive 
lsblk
cat /etc/fstab 
reboot
sudo rm bg.png 
reboot
sudo systemctl edit ollama.service
systemctl show ollama -p User
cat /etc/systemd/system/ollama.service.d/override.conf
sudo chown -R ollama:ollama /DataDrive/Games/AI/blobs/
sudo chown -R ollama:ollama /DataDrive/Games/AI/manifests/
ls /usr/share/ollama/.ollama/models
ls /var/lib/ollama/.ollama/models
ls /var/lib/ollama/
sudo cp -rn /usr/share/ollama/.ollama/models/blobs /DataDrive/Games/AI/
sudo cp -rn /usr/share/ollama/.ollama/models/manifests/ /DataDrive/Games/AI/
sudo systemctl daemon-reload
sudo systemctl restart ollama
curl http://127.0.0.1:11434/api/tags
echo 'export OLLAMA_MODELS=/DataDrive/Games/AI' >> ~/.bashrc
nano ~/.bashrc 
journalctl b -1 -r
journalctl -b -1 -r
nano ubuntuRicePack/*.log
nano ubuntuRicePack/ubuntu-screen-freeze.logs 
sudo apt autoremove --purge && sudo apt clean
sudo dpkg --configure -a && sudo apt --fix-broken install && sudo apt autoremove --purge && sudo apt clean 
df -h /boot
ls /boot/
pkill -f nautilus
nautilus --new-window 2>&1 | tee /tmp/nautilus-debug.log
sudo apt install preload
sudo nano /etc/preload.conf
sudo systemctl restart preload
cd ~/Desktop/
ls
cat code.desktop 
cat google-chrome.desktop 
cat -n code.desktop 
cat -n google-chrome.desktop 
ls ~/.config/google-chrome/Default/
ls ~/.config/google-chrome/Profile\ 1/
ls ~/.config/google-chrome/
cp ~/Desktop/chrome-profile1.desktop ~/.local/share/applications/
nano chrome-profile2.desktop
nano chrome-profile1.desktop
cp ~/Desktop/chrome-profile2.desktop ~/.local/share/applications/
chmod +x ~/Desktop/chrome-profile*.desktop
gio set ~/Desktop/chrome-profile1.desktop metadata::trusted true
gio set ~/Desktop/chrome-profile2.desktop metadata::trusted true
nano ~/Desktop/code.desktop
nano ~/.local/share/applications/code.desktop
update-desktop-database ~/.local/share/applications
ls ~/.local/share/applications
cat chrome-profile1.desktop 
cat chrome-profile2.desktop 
cd ../ubuntuRicePack/
ls installation/
cd installation/
cat etc-
cat etc-default-grub 
cat -n etc-grub.d-10_linux 
cat /etc/default/grub
cat /boot/grub/grub.cfg 
sudo cat -n /boot/grub/grub.cfg 
sudo nano /etc/default/grub
sudo nano -l /etc/grub.d/09_custom
sudo cat /boot/grub/grub.cfg 
sudo nano /boot/grub/grub.cfg 
sudo code /boot/grub/grub.cfg 
sudo code --no-sandbox /boot/grub/grub.cfg 
sudo code --no-sandbox /home/ibrahim/Downloads/ /boot/grub/grub.cfg 
sudo code --no-sandbox --user-data-dir /home/ibrahim/Downloads/ /boot/grub/grub.cfg 
sudo cat /boot/grub/grub.cfg | grep -n menuentry
sudo chmod -x /etc/grub.d/05_debian_theme
sudo chmod -x /etc/grub.d/10_linux
sudo chmod -x /etc/grub.d/20_memtest86+
sudo chmod -x /etc/grub.d/35_fwupd   # if exists and executable
ls -lah /etc/grub.d/
sudo chmod -x /etc/grub.d/30_os-prober 
sudo chmod +x /etc/grub.d/09_custom
ls -l /etc/grub.d/
sudo update-grub
sudo grep -n "menuentry\|submenu" /boot/grub/grub.cfg
cat /etc/grub.d/09_custom
cls
sudo nano /etc/grub.d/09_custom
exit
sudo code --no-sandbox /boot/grub/grub.cfg 
sudo code --no-sandbox /home/ibrahim/Downloads/ /boot/grub/grub.cfg 
sudo code --no-sandbox --user-data-dir /home/ibrahim/Downloads/ /boot/grub/grub.cfg 
sudo cat /boot/grub/grub.cfg | grep -n menuentry
sudo chmod -x /etc/grub.d/10_linux
sudo chmod -x /etc/grub.d/35_fwupd   # if exists and executable
ls -lah /etc/grub.d/
sudo chmod -x /etc/grub.d/30_os-prober 
cat /etc/grub.d/09_custom
ls ~/.nanorc 
sudo cp ~/.nanorc /root/
mkdir -p /root/nano-backups/
sudo mkdir -p /root/nano-backups/
sudo nano /etc/grub.d/09_custom
sudo chmod +x /etc/grub.d/09_custom
ls /etc/grub.d/
sudo chmod -x  /etc/grub.d/30_uefi-firmware 
sudo  cd/etc/grub.d/ 
sudo  cd /etc/grub.d/ 
cd /etc/grub.d/ 
for file in *; do [ -f "$file" ] && awk 'NR==162 || NR==170 {if(!printed_name){print "\n=== File: " FILENAME " ==="; printed_name=1} print "Line " NR ": " $0}' "$file"; done
for file in *; do [ -f "$file" ] && awk 'NR>=160 && NR<=173 {if(NR==160){print "\n=== File: " FILENAME " ==="} print "Line " NR ": " $0}' "$file"; done
cls
sudo chmod -x /etc/grub.d/09_custom
sudo chmod -x /etc/grub.d/05_debian_theme
sudo chmod -x /etc/grub.d/20_linux_xen
sudo chmod -x /etc/grub.d/10_linux_zfs
sudo chmod -x /etc/grub.d/20_memtest86+
sudo chmod -x /etc/grub.d/30_os-prober
sudo chmod -x /etc/grub.d/30_uefi-firmware
sudo chmod -x /etc/grub.d/35_fwupd   # if exists
sudo chmod +x /etc/grub.d/10_linux   # make sure it's executable
sudo chmod +x /etc/grub.d/40_custom  # make sure it's executable
ls -l /etc/grub.d/
cat README 
sudo nano /etc/default/grub
sudo nano /etc/grub.d/40_custom
sudo cat /etc/grub.d/40_custom
sudo update-grub
sudo grep -n "menuentry\|submenu" /boot/grub/grub.cfg
exit
sudo grep -n "menuentry\|submenu" /boot/grub/grub.cfg
powerprofilesctl list
cat configs/power-menu/ib-power-menu 
cd /Windows/Scripts/
ls
cat Set-HighPriority.ps1 
cat Switch-PowerMode.ps1 
cat Check-Temps.ps1 
cls
exit
sudo chmod -x /etc/grub.d/09_custom
sudo chmod -x /etc/grub.d/05_debian_theme
sudo chmod -x /etc/grub.d/20_linux_xen
sudo chmod -x /etc/grub.d/10_linux_zfs
sudo chmod -x /etc/grub.d/20_memtest86+
sudo chmod -x /etc/grub.d/30_os-prober
sudo chmod -x /etc/grub.d/30_uefi-firmware
sudo chmod -x /etc/grub.d/35_fwupd   # if exists
sudo chmod +x /etc/grub.d/10_linux   # make sure it's executable
sudo chmod +x /etc/grub.d/40_custom  # make sure it's executable
ls -l /etc/grub.d/
cat README 
sudo nano /etc/default/grub
sudo nano /etc/grub.d/40_custom
sudo cat /etc/grub.d/40_custom
sudo update-grub
sudo grep -n "menuentry\|submenu" /boot/grub/grub.cfg
exit
clc
journalctl -b -1 -r
hciconfig -a
bluetoothctl show
bluetoothctl pair 41:42:34:F9:E0:68
sudo wpctl status | grep -i blue
pkill blueman-applet
xla
pkill -f blueman
sudo ps aux | grep -i blueman
bluetoothctl disconnect 41:42:34:F9:E0:68
sleep 5 && bluetoothctl connect 41:42:34:F9:E0:68
sudo dmesg | grep -iE "hci0|bluetooth|btusb"
sudo dmesg | grep -i "hci0|bluetooth|btusb"
bluetoothctl info 41:42:34:F9:E0:68 | grep Connected
wpctl status | grep -i blue
bluetoothctl info 41:42:34:F9:E0:68 
bluetoothctl connect 41:42:34:F9:E0:68
sleep2
sleep 2
cat Desktop/.bt-connect.sh 
bluetoothctl connect 41:42:32:68:A9:BF
cd Desktop/
cls
bluetoothctl info 41:42:32:68:A9:BF
bluetoothctl info 41:42:34:F9:E0:68
exit
sudo cat /boot/grub/grub.cfg | grep -n menuentry
sudo chmod -x /etc/grub.d/10_linux
sudo chmod -x /etc/grub.d/35_fwupd   # if exists and executable
ls -lah /etc/grub.d/
sudo chmod -x /etc/grub.d/30_os-prober 
cat /etc/grub.d/09_custom
ls ~/.nanorc 
sudo cp ~/.nanorc /root/
mkdir -p /root/nano-backups/
sudo mkdir -p /root/nano-backups/
sudo nano /etc/grub.d/09_custom
sudo chmod +x /etc/grub.d/09_custom
ls /etc/grub.d/
sudo chmod -x  /etc/grub.d/30_uefi-firmware 
sudo  cd/etc/grub.d/ 
sudo  cd /etc/grub.d/ 
cd /etc/grub.d/ 
for file in *; do [ -f "$file" ] && awk 'NR==162 || NR==170 {if(!printed_name){print "\n=== File: " FILENAME " ==="; printed_name=1} print "Line " NR ": " $0}' "$file"; done
for file in *; do [ -f "$file" ] && awk 'NR>=160 && NR<=173 {if(NR==160){print "\n=== File: " FILENAME " ==="} print "Line " NR ": " $0}' "$file"; done
sudo chmod -x /etc/grub.d/09_custom
sudo chmod -x /etc/grub.d/05_debian_theme
sudo chmod -x /etc/grub.d/20_linux_xen
sudo chmod -x /etc/grub.d/10_linux_zfs
sudo chmod -x /etc/grub.d/20_memtest86+
sudo chmod -x /etc/grub.d/30_os-prober
sudo chmod -x /etc/grub.d/30_uefi-firmware
sudo chmod -x /etc/grub.d/35_fwupd   # if exists
sudo chmod +x /etc/grub.d/10_linux   # make sure it's executable
sudo chmod +x /etc/grub.d/40_custom  # make sure it's executable
ls -l /etc/grub.d/
cat README 
sudo nano /etc/default/grub
sudo nano /etc/grub.d/40_custom
sudo cat /etc/grub.d/40_custom
sudo update-grub
sudo grep -n "menuentry\|submenu" /boot/grub/grub.cfg
exit
sudo grep -n "menuentry\|submenu" /boot/grub/grub.cfg
powerprofilesctl list
cat configs/power-menu/ib-power-menu 
cd /Windows/Scripts/
ls
cat Set-HighPriority.ps1 
cat Switch-PowerMode.ps1 
cat Check-Temps.ps1 
exit
sudo apt install cpupower brightnessctl util-linux
sudo apt install brightnessctl util-linux
sudo apt update && sudo apt install linux-tools-common linux-tools-$(uname -r)
sudo nano configs/power-menu/ib-power-mode
sudo chmod +x configs/power-menu/ib-power-mode 
chmod +x configs/power-menu/ib-power-mode 
nano ~/ubuntuRicePack/configs/power-menu/ib-power-menu
mkdir -p ~/.local/bin
cp ~/ubuntuRicePack/configs/power-menu/ib-power-menu ~/.local/bin/
cpupower frequency-info
cat /usr/local/bin/ib-power-mode
cp  /usr/local/bin/ib-power-mode configs/power-menu/
cp  /usr/local/bin/ib-power-mode configs/power-menu/ib-power-mode 
sudo cp  /usr/local/bin/ib-power-mode configs/power-menu/ib-power-mode 
nano ~/.local/bin/ib-power-menu 
sudo ib-power-mode balanced
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor
sudo ib-power-mode saver
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor && cat /sys/devices/system/cpu/cpu0/cpuidle/state*/disable 
sudo ib-power-mode maximum
cat /proc/sys/vm/swappiness
ib-power-menu
ls ~/Desktop/
cp ~/.local/share/applications/ib-power-menu.desktop configs/power-menu/
Exec=ptyxis -- bash -c "/home/ibrahim/.local/bin/ib-power-menu; exec bash"
Exec=gnome-terminal -- bash -c "/home/ibrahim/.local/bin/ib-power-menu; exec bash"
Exec=gnome-terminal --bash -c "/home/ibrahim/.local/bin/ib-power-menu; exec bash"
sudo nano /usr/local/bin/ib-power-mode
chmod +x configs/power-menu
sudo chmod +x /usr/local/bin/ib-power-mode
nano configs/power-menu/ib-power-menu-launcher
tail -f ~/.local/state/ubuntuRicePack/logs/power-profiles.log
nano ~/.local/bin/ib-power-menu-launcher
chmod +x ~/.local/bin/ib-power-menu-launcher
chmod +x ~/.local/bin/ib-power-menu
nano ~/.local/share/applications/ib-power-menu.desktop
cp ~/.local/share/applications/ib-power-menu.desktop ~/Desktop/
cp ~/.local/share/applications/ib-power-menu.desktop ~/ubuntuRicePack/configs/power-menu/
cat  ~/.local/share/applications/ib-power-menu.desktop
chmod +x ~/Desktop/ib-power-menu.desktop
gio set ~/Desktop/ib-power-menu.desktop metadata::trusted true
update-desktop-database ~/.local/share/applications
cat  ~/.local/state/ubuntuRicePack/logs/power-profiles.log
nano ~/.local/share/applications/
nano ~/.local/share/applications/cls
nano ~/.local/bin/ib-power-menu
cat scripts/12-install-power-profiles.sh 
ls configs/power-menu/
nano scripts/12-install-power-profiles.sh 
chmod +x ~/ubuntuRicePack/scripts/12-install-power-profiles.sh
git add configs/power-menu/*
git add scripts/12-install-power-profiles.sh 
git commit -m "added power profiles"
cls
git add *.md
git commit -m "improved doccumentation"
ls ~
ls ~/.bashrc 
sudo nano ~/.bashrc 
ls ~/nano-backups/
sudo ls /root/
sudo ls /root/nano-backups
nano ~/.bashrc 
ls -lafh  ~/.bashrc 
ls -lafh  ~/.bash
git add scripts/*
git add installation/*
git commit -m "Update GRUB configuration and fix script paths for consistency"
git push
cls
cls
nano .bashrc 
ls -lf .bashrc 
ls -lahf .bashrc 
ls --help
ls -louUtOSiahf .bashrc 
ls -louUOSiahf .bashrc 
git add scripts/*
git add installation/*
git commit -m "Update GRUB configuration and fix script paths for consistency"
git push
cat .bash_history 
echo 'export OLLAMA_MODELS=/DataDrive/Games/AI' >> ~/.bashrc
cat .bash_history | grep -i -n bashrc
stat ~/.bashrc
ls -la ~/.*bash* 2>/dev/null
find ~/.local/state/ubuntuRicePack -type f -name ".bashrc" 2>/dev/null
nano /home/ibrahim/.local/state/ubuntuRicePack/backups/20260829-064120-150652/home/ibrahim/.bashrc
cat  /home/ibrahim/.local/state/ubuntuRicePack/backups/20260829-064120-150652/home/ibrahim/.bashrc > .bashrc 
nano .bashrc 
cat  /home/ibrahim/.local/state/ubuntuRicePack/backups/20260829-064120-150652/home/ibrahim/.bashrc > ubuntuRicePack/configs/.bashrc 
find ~ -maxdepth 2 \( -name ".bashrc~" -o -name ".bashrc.bak" -o -name ".bashrc.orig" -o -name ".bashrc.old" \) 2>/dev/null
cd ubuntuRicePack/
git status 
cls
exit
cp ~/.bashrc ~/.bashrc.backup-$(date +%Y%m%d-%H%M%S)
exit
cp ~/.bashrc ~/.bashrc.backup-$(date +%Y%m%d-%H%M%S)
exit
cd /Windows/Users/ibrahim/Desktop/
ls
nano  computer\ info.txt 
cls
ls *.txt
cat computer\ info.txt 
lsblk
cd /DataDrive/Downloads/Repositories/
git clone https://github.com/odysseus-dev/odysseus.git
git clone https://github.com/ultraworkers/claw-code
git clone https://github.com/icecc/icecream
journalctl -r | grep network
journalctl -r -b | grep network
cls
git clone https://github.com/icecc/icecream
git clone https://github.com/ultraworkers/claw-code
ls 
cd icecream/ && git status
cd ..
cd icecream/ && git status && cd ..
cd odysseus/ && git status && cd ..
cd claw-code/  && git status && cd ..
git clone https://github.com/anomalyco/opencode
cls
cp -r ~/ubuntuRicePack/* .
cp -r ~/ubuntuRicePack/* /DataDrive/Downloads/Repositories/ubuntuRicePack/*
ls 
cd icecream/ && git status
cd icecream/ && git status && cd ..
cd odysseus/ && git status && cd ..
cd claw-code/  && git status && cd ..
git clone https://github.com/anomalyco/opencode
cp -r ~/ubuntuRicePack/* .
cp -r ~/ubuntuRicePack/* /DataDrive/Downloads/Repositories/ubuntuRicePack/*
cd tests/
ls
rm -rf **/
cd ..
git add installation/autoinstall-* ubuntu-screen-freeze.logs configs/vscode/*
git add installation/autoinstall-* ubuntu-screen-freeze.logs configs/vscode/* configs/extensions/*
git commit -m "mid commit, not to take it seriously"
git add installation/autoinstall-* ubuntu-screen-freeze.logs configs/vscode/  configs/extensions/
git add installation/autoinstall-* ubuntu-screen-freeze.logs configs/vscode/  configs/extensions/ assets/wallpapers/readme.txt 
git commit -m "mid commit 2"
git config pull.rebase false
git pull
git status
git push
cls
exit
gsettings set org.gnome.shell.extensions.dash-to-dock show-icons-emblems false
sudo apt install gnome-shell-extension-manager
exit
reboot
exit
git status
git push
exit
s
docker --version 
cp .env.example .env
cat .env
cat docker-compose.yml 
uvicorn --version
python info
python --info
cat odysseus-ui.service
npm --version
cat README.md 
cat website/setup.md 
docker container ls
docker ps -a
docker ps -s
cat install-service.sh 
ls
python --version #the version i like to use
/usr/bin/python --version #the version i like to use

/usr/bin/python3 --version #the version i have from ubuntu's installation
which python  #the version i like to use
which /usr/bin/python  #the version i dont like
cls
exit
cat docker-compose.yml 
uvicorn --version
python info
python --info
cat odysseus-ui.service
npm --version
cat README.md 
cat website/setup.md 
docker container ls
docker ps -a
docker ps -s
cat install-service.sh 
ls
python --version #the version i like to use
/usr/bin/python --version #the version i like to use
/usr/bin/python3 --version #the version i have from ubuntu's installation
which python  #the version i like to use
which /usr/bin/python  #the version i dont like
ls archive-settings/
cd archive-settings/
cat * | head -5
cat all-gsettings.txt | head -5
cat dconf-full.conf | head -5
cat extensions-list.txt 
cat extensions-settings.dconf | head -5
cat summary.txt
cat terminal-settings.dconf | head -5
cat terminal-settings.dconf | tail -15
nano backup.sh
chmod +x backup.sh 
sudo chown ibrahim:ibrahim  backup.sh 
sudo chmod +x backup.sh 
sudo chmod -x backup.sh 
chmod -x backup.sh 
sudo chown ibrahim:ibrahim -R .
ls -lafh
./backup.sh
{     echo "=== Full gsettings export ===";     gsettings list-recursively | awk '
        {
            schema = $1
            key = $2
            type = $3
            value = substr($0, index($0,$4))
            if (schema != prev_schema) {
                if (NR > 1) print ""
                print "[" schema "]"
                prev_schema = schema
            }
            print schema " " key " " type " " value
        }
    '; } > all-gsettings.txt
{     echo "=== Full gsettings export ===";     gsettings list-recursively | awk '
        {
            schema = $1
            key = $2
            type = $3
            value = substr($0, index($0,$4))
            if (schema != prev_schema) {
                if (NR > 1) print ""
                print "[" schema "]"
                prev_schema = schema
            }
            print schema " " key " " type " " value
        }
    '; } > all-gsettings.txt
dconf dump / > dconf-full.conf
gnome-extensions list | sort > extensions-list.txt
dconf dump /org/gnome/shell/extensions/ > extensions-settings.dconf
{     echo "=== WM Keybindings ===";     gsettings list-recursively org.gnome.desktop.wm.keybindings;     echo "";     echo "=== Media Keys ===";     gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys;     echo "";     echo "=== Shell Keybindings ===";     gsettings list-recursively org.gnome.shell.keybindings;     echo "";     echo "=== Custom Keybindings ===";     gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys.custom-keybinding; } > keybindings.txt
{     echo "Export date: $(date)";     echo "Hostname: $(hostname)";     echo "";     echo "--- Appearance ---";     echo "GTK theme: '$(gsettings get org.gnome.desktop.interface gtk-theme)'";     echo "Icon theme: '$(gsettings get org.gnome.desktop.interface icon-theme)'";     echo "Cursor theme: '$(gsettings get org.gnome.desktop.interface cursor-theme)'";     echo "Font: '$(gsettings get org.gnome.desktop.interface font-name)'";     echo "Monospace font: '$(gsettings get org.gnome.desktop.interface monospace-font-name)'";     echo "Wallpaper URI: '$(gsettings get org.gnome.desktop.background picture-uri)'";     echo "Dark mode: '$(gsettings get org.gnome.desktop.interface color-scheme)'";     echo "";     echo "--- Power ---";     echo "Sleep timeout AC: $(gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-ac-timeout)";     echo "Sleep timeout battery: $(gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-battery-timeout)";     echo "";     echo "--- Extensions (enabled) ---";     gnome-extensions list --enabled | sort;     echo "";     echo "--- Extensions (disabled) ---";     gnome-extensions list --disabled | sort; } > summary.txt
cat keybindings.txt 
{     echo "=== WM Keybindings ===";     gsettings list-recursively org.gnome.desktop.wm.keybindings;     echo "";     echo "=== Media Keys ===";     gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys;     echo "";     echo "=== Shell Keybindings ===";     gsettings list-recursively org.gnome.shell.keybindings;     echo "";     echo "=== Custom Keybindings ===";     gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys.custom-keybinding; } > keybindings.txt
cat keybindings.txt | head -5
cat keybindings.txt | tail  -5
{     echo "=== WM Keybindings ===";     gsettings list-recursively org.gnome.desktop.wm.keybindings;     echo "";     echo "=== Media Keys ===";     gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys;     echo "";     echo "=== Shell Keybindings ===";     gsettings list-recursively org.gnome.shell.keybindings;     echo "";     echo "=== Custom Keybindings ==="
    paths=$(gsettings get org.gnome.settings-daemon.plugins.media-keys custom-keybindings)
    paths=$(echo "$paths" | sed "s/^@as //; s/^\[//; s/\]$//; s/, /\n/g; s/'//g");     if [[ -n "$paths" ]]; then         while IFS= read -r path; do             echo "[$path]";             gsettings list-recursively org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:"$path";             echo ""
        done <<< "$paths";     else         echo "(none)";     fi; } > keybindings.txt
cat keybindings.txt | tail -20
{     echo "=== Power Profile System ===";     echo "CPU Governor: $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)";     echo "Energy Performance Preference: $(cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference 2>/dev/null || echo N/A)";     echo "Swappiness: $(cat /proc/sys/vm/swappiness)";     echo "Idle States Disabled: $(cat /sys/devices/system/cpu/cpu0/cpuidle/state*/disable 2>/dev/null | tr '\n' ' ')";     echo "";     echo "=== Last Power Mode Change ===";     tail -5 ~/.local/state/ubuntuRicePack/logs/power-profiles.log; } > power-profiles.txt
ls -lh /DataDrive/Downloads/Repositories/ubuntuRicePack/archive-settings/
dconf dump /org/gnome/terminal/legacy/ > terminal-settings.dconf
cat terminal-settings.dconf 
dconf dump /org/gnome/Ptyxis/ > terminal-settings.dconf
cat terminal-settings.dconf | head -20
cd ..
ls scripts/
cat scripts/05-apply-gnome-settings.sh  | head -20
pwd
cls
exit
ls scripts/
cat scripts/05-apply-gnome-settings.sh  | head -20
pwd
journalctl -b 1 -r
journalctl -b -n 1 -r
journalctl -b -1 -r
cls
exit
ls /etc/default/
ls /etc/default/grub.d/
cd  /etc/default/grub.d/
cls
ls
nano ../grub
journalctl -b -1 -r err
cls
exit
pip install flask psycopg2-binary 
python app.py
pip install  -r requirements.txt 
pwd
exit
nano ../grub
journalctl -b -1 -r err
pip install flask psycopg2-binary 
python app.py
pip install  -r requirements.txt 
dconf dump /org/gnome/shell/extensions/rice-dock@ib-hussain
dconf dump /org/gnome/shell/extensions/rice-dock@ib-hussain/
gsettings list-recursively org.gnome.shell.extensions.rice-dock@ib-hussain
gnome-extensions list
gnome-extensions list enabled
gnome-extensions list -- enabled
gnome-extensions list --enabled
gsettings list-schemas | grep -i rice-dock
gsettings list-schemas | grep -i rice
cd ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/schemas/
# Get the .gschema.xml from the extension
find ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain -name "*.gschema.xml"
grep -A2 "<schema" ~/.local/share/gnome-shell/extensions/rice-dock@ib-hussain/schemas/*.gschema.xml
dconf dump /org/gnome/shell/extensions/rice-dock/
dconf dump /org/gnome/shell/extensions/
cat /DataDrive/Downloads/Repositories/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/metadata.json 
cls
dconf dump /org/gnome/shell/extensions/dash-to-dock/
clx
exit
clx
exit
tree -L 2
cat metadata.json 
cat COPYING | head -20
git init
git add . && git commit -m "initial commit"
ls
ls example_dock/
cat example_dock/css/navbar.css 
cls
cd /DataDrive/Downloads/Repositories
mv rice-dock@ib-hussain arch-style-dock@ib-hussain
cd arch-style-dock@ib-hussain
cat /DataDrive/Downloads/Repositories/ubuntuRicePack/configs/extensions/rice-dock@ib-hussain/metadata.json 
clx
exit
clx
exit
tree -L 2
cat metadata.json 
cat COPYING | head -20
git init
git add . && git commit -m "initial commit"
ls
ls example_dock/
cat example_dock/css/navbar.css 
cd /DataDrive/Downloads/Repositories
mv rice-dock@ib-hussain arch-style-dock@ib-hussain
cd arch-style-dock@ib-hussain
ls ../ubuntuRicePack/
ls ../ubuntuRicePack/scripts/
cat  ../ubuntuRicePack/scripts/04-setup-extensions.sh 
mkdir -p dev
chrome dev/dock-mockup.html
dconf dump /org/gnome/extensions/dash-to-dock/
dconf dump /org/gnome/shell/extensions/dash-to-dock/
cat dev/dock-mockup.html 
nano dev/dock-mockup.html
nano dev/dock-mockup2.html
rm dev/dock-mockup2.html 
git add .
git commit -m "second commit"
nano extension.js
nano prefs.js
nano docking.js
nano appIcons.js
glib-compile-schemas schemas/
gsettings --schemadir schemas list-keys org.gnome.shell.extensions.arch-style-dock | grep -E 'dock-theme|magnification|dock-roundness'
gsettings --schemadir schemas get org.gnome.shell.extensions.arch-style-dock dock-theme
gsettings --schemadir schemas get org.gnome.shell.extensions.arch-style-dock dock-roundness
gsettings --schemadir schemas get org.gnome.shell.extensions.arch-style-dock magnification-enabled
grep -rn "rice-dock" --include="*.js" --include="*.ui" --include="*.scss" .
grep -rn "org.gnome.shell.extensions.dash-to-dock'" --include="*.js" .
git add . && git commit -am "phase3a complete"
grep -n "dash-background" stylesheet.css | head -20
ls *style*
nano stylesheet.css 
cat  stylesheet.css  | tail -20
gnome-extensions disable arch-style-dock@ib-hussain
gnome-extensions disable rice-dock@ib-hussain
sleep 2
gnome-extensions enable  arch-style-dock@ib-hussain
grep -n "18.6862745098" stylesheet.css
dconf dump /org/gnome/shell/extensions/arch-style-dock/ | head -20
cd /DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain
ln -sfn "$PWD" ~/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain
ls -la ~/.local/share/gnome-shell/extensions/ | grep arch-style
ls ~/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/metadata.json
ls ~/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/schemas/gschemas.compiled
gnome-extensions enable arch-style-dock@ib-hussain
gnome-extensions info arch-style-dock@ib-hussain
gsettings get org.gnome.shell enabled-extensions | tr ',' '\n' | grep -E 'rice|arch'
gsettings get org.gnome.shell enabled-extensions
gsettings get org.gnome.shell disabled-extensions
python temp.py 
gnome-extensions list --enabled | grep arch-style
nano .gitignore
nano temp.py
/usr/bin/python3 temp.py
gsettings get org.gnome.shell enabled-extensions | tr ',' '\n' | grep arch-style
rm -f temp.py
cls
dconf write /org/gnome/shell/extensions/arch-style-dock/dock-position "'BOTTOM'"
dconf write /org/gnome/shell/extensions/arch-style-dock/dock-fixed true
dconf write /org/gnome/shell/extensions/arch-style-dock/intellihide false
dconf dump /org/gnome/shell/extensions/arch-style-dock/
grep -c "224, 210, 238" stylesheet.css
gnome-session-quit --logout --no-prompt
dconf write /org/gnome/shell/extensions/arch-style-dock/intellihide false
dconf dump /org/gnome/shell/extensions/arch-style-dock/
grep -c "224, 210, 238" stylesheet.css
dconf write /org/gnome/shell/extensions/arch-style-dock/require-pressure-to-show false
dconf read /org/gnome/shell/extensions/arch-style-dock/require-pressure-to-show
dconf write /org/gnome/shell/extensions/arch-style-dock/hide-delay 1.8
dconf write /org/gnome/shell/extensions/arch-style-dock/hide-delay 3
dconf write /org/gnome/shell/extensions/arch-style-dock/show-delay 0.5
dconf write /org/gnome/shell/extensions/arch-style-dock/hide-delay 3.0
dconf dump /org/gnome/shell/extensions/arch-style-dock/ 
dconf write /org/gnome/shell/extensions/arch-style-dock/autohide false
dconf write /org/gnome/shell/extensions/arch-style-dock/autohide true
journalctl --user -b -o cat | grep -iE 'arch-style-dock' | tail -20
tree -L 3 .
nano magnification.js
cat magnification.js | head -10
git diff --stat HEAD
git diff HEAD
glib-compile-schemas schemas/
ls -la ~/.local/share/gnome-shell/extensions/ | grep arch-style
cls
grep -n "placeholder, see below\|St?.ThemeContext" magnification.js
nano extension.js
node --check extension.js 2>&1 | head -5
node --check magnification.js 2>&1 | head -5
grep -n "sanity|St?.ThemeContext" magnification.js
grep -n "sanity" magnification.js
gnome-session-quit --logout --no-prompt
grep -n "placeholder, see below\|St?.ThemeContext" magnification.js
nano extension.js
ls -la ~/.local/share/gnome-shell/extensions/ | grep arch-style
node --check extension.js 2>&1 | head -5
node --check magnification.js 2>&1 | head -5
gnome-extensions info arch-style-dock@ib-hussain
journalctl --user -b -o cat | grep -F '[arch-style-dock@ib-hussain]' | tail -40
grep -n "sanity|St?.ThemeContext" magnification.js
grep -n "sanity" magnification.js
cls
nano magnification.js
node --check magnification.js
git add . && git commit -am "before lgout"
gnome-session-quit --logout --no-prompt
node --check magnification.js 2>&1 | head -5
grep -n "sanity|St?.ThemeContext" magnification.js
grep -n "sanity" magnification.js
nano magnification.js
node --check magnification.js
git add . && git commit -am "before lgout"
gnome-extensions info arch-style-dock@ib-hussain
journalctl --user -b -o cat | grep -F '[arch-style-dock@ib-hussain]' | tail -40
dconf write /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size 72
dconf write /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size 48
tree -L 4 .
ibrahim@ibLaptop{/DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain}: gnome-extensions info arch-style-dock@ib-hussain
arch-style-dock@ib-hussain
ibrahim@ibLaptop{/DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain}: journalctl --user -b -o cat | grep -F '[arch-style-dock@ib-hussain]' | tail -40
[arch-style-dock@ib-hussain] disabled
[arch-style-dock@ib-hussain] dock manager failed to start: DashToDockBasicHandler@file:///home/ibrahim/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/utils.js:38:23
[arch-style-dock@ib-hussain] phase=dock-manager result=fail
[arch-style-dock@ib-hussain] DashToDockBasicHandler@file:///home/ibrahim/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/utils.js:38:23
[arch-style-dock@ib-hussain] enabling on GNOME 50.1; logo=/home/ibrahim/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/media/logo.png
[arch-style-dock@ib-hussain] isolated Show Applications logo from shell-theme artwork
[arch-style-dock@ib-hussain] dock manager started
[arch-style-dock@ib-hussain] phase=enable result=ok
ibrahim@ibLaptop{/DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain}: dconf write /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size 72
ibrahim@ibLaptop{/DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain}: dconf write /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size 48
ibrahim@ibLaptop{/DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain}: cls
cls
nano magnification.js 
node --check magnification.js && echo OK
glib-compile-schemas schemas/
node --check docking.js && echo docking_ok
node --check magnification.js && echo mag_ok
git diff HEAD
gnome-session-quit --logout --no-prompt
glib-compile-schemas schemas/
gnome-session-quit --logout --no-prompt
gnome-extensions info arch-style-dock@ib-hussain
journalctl --user -b -o cat | grep -F '[arch-style-dock@ib-hussain]' | tail -60
journalctl --user -b -o cat | grep 'hoverChanged' | tail -40
dconf write /org/gnome/shell/extensions/arch-style-dock/magnification-strength 0.45
git add magnification.js 
git commit -m "saved"
node --check docking.js && echo docking_ok
node --check magnification.js && echo mag_ok
git diff HEAD
cls
node --check docking.js && echo ok
git commit -am "before logout"
git push
gnome-session-quit --logout --no-prompt
gnome-session-quit --logout --no-prompt
cd /DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain
cls
cat appIcons.js 
cat appIconIndicators.js 
cat appIconsDecorator.js 
cat appSpread.js 
cat dash.js 
cat dbusmenuUtils.js 
cat desktopIconsIntegration.js 
cat docking.js 
ls
ibrahim@ibLaptop{/DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain}: cls
nano magnification.js 
node --check magnification.js && echo OK
node --check docking.js && echo docking_ok
node --check magnification.js && echo mag_ok
git diff HEAD
gnome-session-quit --logout --no-prompt
gnome-session-quit --logout --no-prompt
gnome-extensions info arch-style-dock@ib-hussain
journalctl --user -b -o cat | grep -F '[arch-style-dock@ib-hussain]' | tail -60
journalctl --user -b -o cat | grep 'hoverChanged' | tail -40
dconf write /org/gnome/shell/extensions/arch-style-dock/magnification-strength 0.45
git add magnification.js 
git commit -m "saved"
node --check docking.js && echo docking_ok
node --check magnification.js && echo mag_ok
git diff HEAD
node --check docking.js && echo ok
git commit -am "before logout"
git push
gnome-session-quit --logout --no-prompt
sed -n "252,208p; 208q" theming.js 
sed -n "252,308p; 308q" theming.js 
cat * | grep dock-theme
cat *.js | grep dock-theme
git stat HEAD appIcons.js
git diff  HEAD appIcons.js
cat appIcons.js | grep "enter-event\|leave-event"
cat appIcons.js | grep -n  enter-event
cat appIcons.js | grep leave-event
grep -E '^\s*(function|class|export|const.*=.*=>|async\s+function)' appIcons.js
sed -n 'START,ENDp' appIcons.js
sed -n '136,251p; 251q' appIcons.js
sed -n '1010,1023p; 1023q' appIcons.js
cat dash.js | grep add
cat dash.js | grep display
git switch -c qwen
git switch -c main
git switch  main
git diff HEAD appIcons.js
gnome-extensions enabled
gnome-extensions list
gnome-extensions list --enabled
grep -n "class DockAbstractAppIcon\|_init(app\|hover" appIcons.js
grep -E '^\s*(function|class|export|const.*=.*=>|async\s+function)' filename.js
grep -E '^\s*(function|class|export|const.*=.*=>|async\s+function)' appIcons.js 
grep -E '^\s*(function|class|export|arch.*|const.*=.*=>|async\s+function)' appIcons.js 
grep -E '^\s*(function|class|export|arch|const.*=.*=>|async\s+function)' appIcons.js 
grep -E -n arch  appIcons.js 
grep -E -n '^\s*(function|class|export|const.*=.*=>|async\s+function)' appIcons.js 
grep -n "^import Clutter" appIcons.js
cat appIcons.js | head -10
cat appIcons.js | head -20
cat dependencies/gi.js 
node --check appIcons.js && echo ok
nano temp.py
python3 temp.py 
sed -n '2090,2101p' stylesheet.css
grep -n -A3 "dash-max-icon-size\|dock-roundness" schemas/org.gnome.shell.extensions.arch-style-dock.gschema.xml
sed -i '68s/<default>0.625<\/default>/<default>0.32<\/default>/' schemas/org.gnome.shell.extensions.arch-style-dock.gschema.xml
sed -i '214s/<default>48<\/default>/<default>50<\/default>/' schemas/org.gnome.shell.extensions.arch-style-dock.gschema.xml
sed -n '67,72p;213,216p' schemas/org.gnome.shell.extensions.arch-style-dock.gschema.xml
glib-compile-schemas schemas/
echo $?
dconf read /org/gnome/shell/extensions/arch-style-dock/dock-roundness
cls
dconf reset /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size
dconf read /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size
echo "exit:$?"
node --check appIcons.js && echo appIcons-ok
node --check theming.js && echo theming-ok
dconf read /org/gnome/shell/extensions/arch-style-dock/dash-max-icon-size
echo "exit:$?"
node --check appIcons.js && echo appIcons-ok
node --check theming.js && echo theming-ok
gnome-extensions list --enabled
gnome-extensions disable ubuntu-dock@ubuntu.com
gnome-extensions list 
journalctl --user -b 0 | grep "arch-style-dock" | tail -20
journalctl --user -b 0 | grep "arch-style-dock" | tail -100
grep -n "dash-item-container\|insert_child_at_index\|addedItems\[i\].item\s*=" dash.js
grep -n "addedItems.push\|item:" dash.js
sed -n "850,950p; 970q" dash.js 
npm install --global @ast-grep/cli
ast-grep outline  dash.js 
ast-grep outline  *
nano temp.py 
python3 temp.py 
node --check appIcons.js && echo ok
cls
sed -n '48,85p' dash.js
gnome-extensions disable arch-style-dock@ib-hussain
gnome-extensions enable arch-style-dock@ib-hussain
gnome-session-quit --logout --no-prompt
python3 temp.py 
node --check appIcons.js && echo ok
sed -n '48,85p' dash.js
gnome-session-quit --logout --no-prompt
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain.*hover" | tail -30
grep -rn "magnif" docking.js dash.js intellihide.js theming.js | grep -v "arch-style-dock"
git diff $(git log --diff-filter=A --format="%H" -- docking.js | tail -1) HEAD -- docking.js
git diff HEAD appIcons.js | wc -l
git checkout -- appIcons.js
node --check appIcons.js && echo reverted-ok
cat magnification.js
gnome-extensions disable arch-style-dock@ib-hussain
gnome-extensions enable arch-style-dock@ib-hussain
journalctl --user -b 0 | grep "arch-style-dock" | grep -i magnif | tail -20
journalctl --user -b 0 | grep "arch-style-dock" | grep -i magnif | tail -100
cls
git commit -am "claude limit finish"
git switch qwen
git staus
git status
rm dev/3a317aa5-aceb-43a1-b621-5075da454963_Pasted_Text_1789425499166.txt 
git switch main
git oush
git push
git switch qwen
git switch qwen
cd /DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain
for file in *; do   if [ -f "$file" ]; then     echo "=== File: $file ===";     cat "$file";     echo -e "\n";   fi; done
cls
for file in *; do   if [ -f "$file" ]; then     echo "=== File: $file ===";     cat -n "$file";     echo -e "\n";   fi; done
for file in *.js; do   if [ -f "$file" ]; then     echo "=== File: $file ===";     cat -n "$file";     echo -e "\n";   fi; done
grep -rn "magnif" docking.js dash.js intellihide.js theming.js | grep -v "arch-style-dock"
git diff $(git log --diff-filter=A --format="%H" -- docking.js | tail -1) HEAD -- docking.js
git diff HEAD appIcons.js | wc -l
git checkout -- appIcons.js
node --check appIcons.js && echo reverted-ok
cat magnification.js
journalctl --user -b 0 | grep "arch-style-dock" | grep -i magnif | tail -20
journalctl --user -b 0 | grep "arch-style-dock" | grep -i magnif | tail -100
git commit -am "claude limit finish"
git switch qwen
git staus
rm dev/3a317aa5-aceb-43a1-b621-5075da454963_Pasted_Text_1789425499166.txt 
git oush
git push
git switch qwen
cat extension.js 
cat fileManager1API.js 
cat imports.js 
cat intellihide.js 
cat launcherAPI.js 
cat locationsWorker.js 
cat magnification.js 
cat locations.js 
cat prefs.js 
cat metadata.json 
cat notificationsMonitor.js 
cat theming.js 
cat windowPreview.js 
nano magnification.js 
busctl --user call org.gnome.Shell /org/gnome/Shell org.gnome.Shell.Extensions ReloadExtension s "arch-style-dock@ib-hussain"
dconf dump /org/gnome/shell/extensions/arch-style-dock@ib-hussain/
dconf dump /org/gnome/shell/extensions/
git status
gnome-extensions disable arch-style-dock@ib-hussain
gnome-extensions enable arch-style-dock@ib-hussain
git branch main
cls
git stash
git switch main
git branch -D qwen
node --check magnification.js && echo ok
cls
exit
git stash
git switch main
git branch -D qwen
exit
node --check magnification.js && echo ok
journalctl --user -b 0 | grep -B1 "already disposed" | tail -40
gnome-extensions list --enabled
journalctl --user -b 0 | grep -B1 "arch-style" | tail -40
glib-compile-schemas schemas/
ls -la schemas/gschemas.compiled
readlink -f ~/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain" | tail -30
gnome-extensions disable arch-style-dock@ib-hussain
gnome-extensions enable arch-style-dock@ib-hussain
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain" | tail -10
cls
gnome-extensions info arch-style-dock@ib-hussain
gnome-extensions list --enabled | grep arch-style-dock
gnome-session-quit --logout --no-prompt
ext
exit
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain" | tail -10
gnome-extensions list --enabled | grep arch-style-dock
gnome-session-quit --logout --no-prompt
gnome-extensions info arch-style-dock@ib-hussain
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain" | tail -60
cls
gnome-extensions list --enabled | grep arch-style-dock
ext
exit
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain" | tail -10
gnome-extensions list --enabled | grep arch-style-dock
gnome-extensions info arch-style-dock@ib-hussain
journalctl --user -b 0 | grep "arch-style-dock@ib-hussain" | tail -60
unzip arch-style-dock-0.2.0.zip 
unzip --help
unzip arch-style-dock-0.2.0.zip -d 
unzip arch-style-dock-0.2.0.zip -d /DataDrive/Downloads/Repositories/arch-style-dock@ib-hussain/
unzip arch-style-dock-0.2.0.zip -d /DataDrive/Downloads/Repositories/
rm -rf ../arch-style-dock-0.2.0/
ls  ../arch*
unzip arch-style-dock-0.2.0.zip -d .
ls
mv arch-style-dock-0.2.0/* arch-style-dock-0.2.0/.* . 2>/dev/null
mv arch-style-dock-0.2.0/* arch-style-dock-0.2.0/.* . 
7z x arch-style-dock-0.2.0.zip -aoa -o. && mv arch-style-dock-0.2.0/* . && rmdir arch-style-dock-0.2.0
unzip -o arch-style-dock-0.2.0.zip 
cls
python3 tools/install.py --mockup-defaults --enable
ls /
gnome-session-quit --logout --no-prompt
gnome-extensions info arch-style-dock@ib-hussain
python3 tools/doctor.py
ping google.com
mkdir competition
cd /
lsblk 
umount /Windows 
sudo umount /Windows 
sudo ntfsfix  /dev/sda2
sudo mount -t ntfs-3g -o uid=$(id -u),gid=$(id -g) /dev/sda2 /Windows/
touch /Windows/abc.txt
rm /Windows/abc.txt
exit
mkdir competitiion
exit
unzip -o arch-style-dock-0.2.0.zip 
python3 tools/install.py --mockup-defaults --enable
ls /
gnome-session-quit --logout --no-prompt
gnome-extensions info arch-style-dock@ib-hussain
python3 tools/doctor.py
ping google.com
mkdir competition
cd /
lsblk 
umount /Windows 
sudo umount /Windows 
sudo ntfsfix  /dev/sda2
sudo mount -t ntfs-3g -o uid=$(id -u),gid=$(id -g) /dev/sda2 /Windows/
touch /Windows/abc.txt
rm /Windows/abc.txt
mkdir competitiion
unzip DataThon_Dataset.zip .
unzip DataThon_Dataset.zip -d .
tree -L 3 .
cat PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH/README_DATA_DICTIONARY_v2.1_DRAFT.md 
nano inventory.py
python --version
pip install numpy
pip install pandas
cd PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH/OPS_ZN02_DSTRB_SUBDIV_TXLA_EXTRACT_20230701_20260630/
head -n 3 *
cd ../..
touch processing.ipynb
lsablk
sudo /mnt /dev/sdc1
sudo mount /mnt /dev/sdc1
sudo mount /dev/sdc1 /mnt
lsblk -f
ls /mnt/
pip install polars duckdb
ls
ls /mnt
lsblk
sudo mount /dev/sdd1 /mnt
cp DataThon_Dataset.zip cls
nano inventory.py 
nano rename_extract.py
python rename_extract.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH
python rename_extract.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH --apply
python inventory.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH
cls
exit
python inventory.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH
cls
nano  temp.py
python temp.py
exit
nano  temp.py
python temp.py
nano tasks/part1.py
pip install numpy pandas pyarrwo
pip install numpy pandas pyarrow
cls
exit
unzip arch-style-dock-0.2.0.zip -d .
mv arch-style-dock-0.2.0/* arch-style-dock-0.2.0/.* . 2>/dev/null
mv arch-style-dock-0.2.0/* arch-style-dock-0.2.0/.* . 
7z x arch-style-dock-0.2.0.zip -aoa -o. && mv arch-style-dock-0.2.0/* . && rmdir arch-style-dock-0.2.0
unzip -o arch-style-dock-0.2.0.zip 
python3 tools/install.py --mockup-defaults --enable
ls /
gnome-session-quit --logout --no-prompt
gnome-extensions info arch-style-dock@ib-hussain
python3 tools/doctor.py
ping google.com
mkdir competition
cd /
lsblk 
umount /Windows 
sudo umount /Windows 
sudo ntfsfix  /dev/sda2
sudo mount -t ntfs-3g -o uid=$(id -u),gid=$(id -g) /dev/sda2 /Windows/
touch /Windows/abc.txt
rm /Windows/abc.txt
mkdir competitiion
mkdir tasks
touch task1.py
python inventory.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH
python rename_extract.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH --apply
pip install matplotlib
python tasks/part1.py --root PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH
cls 
nano northgrid_part1_dashboard.py
pip install streamlit duckdb pandas numpy plotly
pip installl streamlit
pip install --upgrade pip
pip install streamlit
streamlit run northgrid_part1_dashboard.py
pip install plotly duckdb
nano build_part1_parquet.py
python build_part1_parquet.py
python -m streamlit run northgrid_part1_dashboard.py
ls
ls PWRDIST_ENT_DWH_EXTRACT_FY2324_FY2526_FULLREFRESH/
cat Datathon.ipynb 
cat build_part1_parquet.py 
cat inventory.md 
cat northgrid_part1_dashboard.py 
cat part1.ipynb 
cat rename_extract.py 
cat task1.py 
ls task/
ls tasks/
cat tasks/
cat tasks/*
CLS
ls outputs/
ls outputs/task1_answer.txt 
cat  outputs/task1_answer.txt 
ls interim_parquet/
cat -n northgrid_part1_dashboard.py 
cls
exi
exit
exi
nano fix4.py
python fix4.py 
cls
exit
cls
cd /DataDrive/Documents/ib-hussain_InternshipWork/
ls
python -m telecom_churn_dashboard.py
ls docs/
exit
cls
sudo chmod ibrahim:ibrahim .
sudo chown ibrahim:ibrahim .
exit
cls
ls
rm logo.svg 
mv arch-logo.svg logo.svg
exit
sudo chmod ibrahim:ibrahim .
sudo chown ibrahim:ibrahim .
ls
rm logo.svg 
mv arch-logo.svg logo.svg
dconf enabled
gsetting enabled
dconf extensions
dconf dump /
gnome-extensions
gnome-extensions help
gnome-extensions --enabled
cls
exit
gnome-extensions --enabled
exit
gnome-extensions list --enabled | grep ubuntu-dock
gnome-extensions list --enabled 
gnome-extensions enable ubuntu-dock@ubuntu.com
ls /usr/share/gnome-shell/extensions/ubuntu-dock@ubuntu.com/media/
sudo glib-compile-schemas /usr/share/gnome-shell/extensions/ubuntu-dock@://ubuntu.com
sudo glib-compile-schemas /usr/share/gnome-shell/extensions/ubuntu-dock@ubuntu.com
ls [200~ibrahim@ibLaptop{/DataDrive/Downloads/University/ComputerNetworks/Lab6}: sudo glib-compile-schemas /usr/share/gnome-shell/extensions/ubuntu-dock@://ubuntu.com
Error opening directory “/usr/share/gnome-shell/extensions/ubuntu-dock@://ubuntu.com”: No such file or directory
ibrahim@ibLaptop{/DataDrive/Downloads/University/ComputerNetworks/Lab6}: sudo glib-compile-schemas /usr/share/gnome-shell/extensions/ubuntu-dock@ubuntu.com
No schema files found: doing nothing.
ibrahim@ibLaptop{/DataDrive/Downloads/University/ComputerNetworks/Lab6}: 
cls
ibrahim@ibLaptop{/DataDrive/Downloads/University/ComputerNetworks/Lab6}: 
clas
ping google.com
cls
cd ~/.vscode/extensions/
mv extensions.json extensions.json.bak
ping google.com
cd ~/.vscode/extensions/
mv extensions.json extensions.json.bak
cat extensions.json
cat extensions.json | head -5
cat extensions.json | tail  -5
cat extensions.json.bak | tail  -5
cat extensions.json.bak | head  -5
cls
cp ~/.vscode/extensions/extensions.json.bak ~/.config/Code/User/extensions.json
rm ~/.vscode/extensions/extensions.json.bak
exit
cls
sudo apt update && sudo apt upgrade -y
sudo apt install mysql-server -y
sudo systemctl enable --now mysql
sudo systemctl status mysql
sudo mysql_secure_installation
sudo mysql
exit
sudo mysql
exit
cd Downloads/
cls
git clone https://github.com/vinnytherobot/MacOSDock.git
cd MacOSDock
npm install
npm run build
npm run watch
npm run lint
make install
npm run build
npm run watch
npm run lint
make install
cat Downloads/MacOSDock/README.md 
gnome-extensions enable macos-dock@vinnytherobot.github.io
gnome-extensions prefs macos-dock@vinnytherobot.github.io
cd /DataDrive/Downloads/Repositories/ib-hussain.github.io2/
cd src/
ls
cls
cat navbar_copy.html 
lsblk
sudo mount /dev/sdc1 /mnt
sudo journalctl 
sudo journalctl -b 1 -r
git clone https://github.com/ib-hussain/arch-style-dock-ib-hussain
cls
fastfetch
cls && fastfetch
cls && fastfetch
git add examples/ metadata.json Makefile assets/ archive/ schemas/
git add stylesheet.css 
git add media/styles.css
git commit -m "Update metadata, add settings schema, and enhance styling for macOS Dock extension

- Updated the `metadata.json` to support GNOME Shell versions 45 through 50.
- Added a new settings schema file `org.gnome.shell.extensions.arch-style-dock.gschema.xml` with options for showing the apps button, running apps, bin, reserving space, and background blur.
- Modified `stylesheet.css` to change the dock's border color, include a web font for "San Francisco", and ensure consistent tooltip styling."
git commit -m "Update metadata, add settings schema, and enhance styling for macOS Dock extension
- Updated the `metadata.json` to support GNOME Shell versions 45 through 50.
- Added a new settings schema file `org.gnome.shell.extensions.arch-style-dock.gschema.xml` with options for showing the apps button, running apps, bin, reserving space, and background blur.
- Modified `stylesheet.css` to change the dock's border color, include a web font for "San Francisco", and ensure consistent tooltip styling."
cls
git commit -m "Update metadata, add settings schema, and enhance styling for macOS Dock extension

- Updated the 'metadata.json' to support GNOME Shell versions 45 through 50.
- Added a new settings schema file 'org.gnome.shell.extensions.arch-style-dock.gschema.xml' with options for showing the apps button, running apps, bin, reserving space, and background blur.
- Modified 'stylesheet.css' to change the dock's border color, include a web font for 'San Francisco', and ensure consistent tooltip styling."
git add TODO.md && git commit -m "added a list of essential demands for the repository"
git add stylesheet.css 
git commit -m "stylesheet edited for further changes"
opencode
rm src/lib/icons.ts src/lib/model/dockModel.ts src/lib/model/cssTransitions.ts
rmdir src/lib/model 2>/dev/null || true
rmdir src/lib/model 2>/dev/null || true
ckls
cls
make disable-ubuntu-dock
make install
make enable
gnome-extensions list 
gnome-extensions list 
gnome-extensions list --enabled
make install
make enable
cls
git status
exit
reboot
gnome-shell --version
gnome-extensions list --enabled
gnome-extensions disable ubuntu-dock@ubuntu.com
gnome-extensions install --force  arch-style-dock@ib-hussain.v17.zip 
gnome-extensions enable arch-style-dock@ib-hussain
gnome-extensions info arch-style-dock@ib-hussain
cls
exit
gnome-extensions info arch-style-dock@ib-hussain
exit
cd /DataDrive/Downloads/Repositories/arch-style-dock-ib-hussain
journalctl -b -o cat /usr/bin/gnome-shell 
cls
journalctl -b -o -r
journalctl -b -r
rm -rf ubuntu-dock@ubuntu.com
sudo rm -rf ubuntu-dock@ubuntu.com
cls
ls
cp /DataDrive/Downloads/Repositories/arch-style-dock-ib-hussain/main/media/logo** .
sudo cp /DataDrive/Downloads/Repositories/arch-style-dock-ib-hussain/main/media/logo** .
sudo cp /DataDrive/Downloads/Repositories/arch-style-dock-ib-hussain/main/media/app*.svg .
sudo rm ubuntu-logo.svg && sudo mv apps-grid.svg ubuntu-logo.svg 
exit
rm VSCode-linux-x64/
sudo rm -rf VSCode-linux-x64/
cd Downloads/
sudo apt install ./code_*.deb
git pull
git branch
git pull
git branch
gnome-extensions disable arch-style-dock@ib-hussain 2>/dev/null || true
git fetch origin && git switch codex/ubuntu-dock-native && make install
cls
make install
gnome-extensions enable ubuntu-dock@ubuntu.com
exit
exit
make install
gnome-extensions list
cls
gnome-extensions info ubuntu-dock@ubuntu.com
cls
gnome-extensions info ubuntu-dock@ubuntu.com
git status
cls
git status
gnome-shell --version
sudo apt update && sudo apt install -y git make sassc gettext libglib2.0-bin
ps aux | packagekitd
ps aux | grep packagekitd
sassc --version
gettext --version
lobglib2.0-bin --version
libglib2.0-bin --version
where python3
which python3
ls /usr/bin/ | grep lib
ls /usr/bin/ | grep lib/libg
ls /usr/bin/ | grep libg
sudo apt install -y git make sassc gettext libglib2.0-bin
git fetch origin && git switch codex/ubuntu-dock-native && git pull --ff-only origin codex/ubuntu-dock-native
cls
gnome-extensions disable arch-style-dock@ib-hussain
gnome-extensions disable ubuntu-dock@ubuntu.com
make install
test -f "$HOME/.local/share/gnome-shell/extensions/arch-native-dock@ib-hussain/schemas/gschemas.compiled" && test -f "$HOME/.local/share/gnome-shell/extensions/arch-native-dock@ib-hussain/stylesheet.css" && test -f "$HOME/.local/share/gnome-shell/extensions/arch-native-dock@ib-hussain/media/arch-logo.png" && echo 'Installed files are present'
gnome-extensions enable arch-native-dock@ib-hussain
gnome-extensions info arch-native-dock@ib-hussain
gnome-extensions info ubuntu-dock@ubuntu.com
env __NV_PRIME_RENDER_OFFLOAD=0 __GLX_VENDOR_LIBRARY_NAME=mesa /usr/share/code/code --new-window
cls
gnome-shell --version
node --version
npm --version
sudo apt install -y git make libglib2.0-bin
git fetch origin && git switch codex/general-dock-backend && git pull --ff-only origin codex/general-dock-backend
gnome-extensions disable ubuntu-dock@ubuntu.com 
gnome-extensions disable arch-native-dock@ib-hussain
make test && make lint
make install
test -f "$HOME/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/extension.js" && test -f "$HOME/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/schemas/gschemas.compiled" && test -f "$HOME/.local/share/gnome-shell/extensions/arch-style-dock@ib-hussain/media/logo.png" && echo 'Installed files are present'
gnome-session-quit --logout
make enable
gnome-extensions enable arch-style-dock@ib-hussain && gnome-extensions ifno arch-style-dock@ib-hussain
gnome-extensions enable arch-style-dock@ib-hussain && gnome-extensions info arch-style-dock@ib-hussain
