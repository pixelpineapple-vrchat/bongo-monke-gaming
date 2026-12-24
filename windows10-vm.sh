#!/bin/bash
# Bongo Windows 10 VM - run on YOUR Linux PC (needs KVM)
# 1) Download Windows 10 ISO from microsoft.com/software-download/windows10
# 2) Save as ~/Downloads/Win10.iso  3) bash windows10-vm.sh
sudo apt-get update && sudo apt-get install -y qemu-system-x86 qemu-utils
[ -f ~/bongo-win10.qcow2 ] || qemu-img create -f qcow2 ~/bongo-win10.qcow2 64G
qemu-system-x86_64 -enable-kvm -m 8192 -smp 4 -cpu host \
 -drive file=$HOME/bongo-win10.qcow2,format=qcow2,if=virtio \
 -cdrom $HOME/Downloads/Win10.iso -boot d \
 -vga virtio -display gtk,gl=on -usb -device usb-tablet \
 -netdev user,id=net0 -device virtio-net-pci,netdev=net0
