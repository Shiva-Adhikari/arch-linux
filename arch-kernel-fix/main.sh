read -p 'Wifi Username: ' wifi_name
read -p 'Wifi password: ' wifi_password

# Connect Wifi
iwctl --passphrase "${wifi_password}" station wlan0 connect "${wifi_name}"

# Check disks
lsblk

# Mount btrfs subvolumes
mount -t btrfs -o subvol=@ /dev/sda2 /mnt
mount -t btrfs -o subvol=@home /dev/sda3 /mnt/home
mount -t btrfs -o subvol=@var /dev/sda2 /mnt/var
mount -t btrfs -o subvol=@log /dev/sda2 /mnt/var/log
mount -t btrfs -o subvol=@pkg /dev/sda2 /mnt/var/cache/pacman/pkg
mount -t btrfs -o subvol=@.snapshots /dev/sda2 /mnt/.snapshots
mount /dev/sda1 /mnt/boot

mkdir -p /mnt/{home,var/log,var/cache/pacman/pkg,.snapshots/boot}

# Update kernel
arch-chroot /mnt /bin/bash -c "pacman -Sy linux linux-lts --noconfirm"

#reboot
