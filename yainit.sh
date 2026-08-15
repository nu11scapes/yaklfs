#!/bin/sh

# make life easier so you dont gotta type full binary paths

PATH=/usr/bin:/usr/sbin:/bin:/sbin
export PATH

# mount psuedo fs

mount -t proc proc /proc
mount -t sysfs sysfs /sys
mount -t devtmpfs devtmpfs /dev
mkdir -p /dev/pts /dev/shm
mount -t devpts devpts /dev/pts
mount -t tmpfs tmpfs /dev/shm

#hmm would ur system work without this?

mount -o remount,rw /

# fstab stuff

while read -r dev mnt type opts dump pass _; do
    case "$dev" in
        ''|\#*) continue ;;
    esac
    mkdir -p "$mnt" 2>/dev/null
    mount -t "$type" -o "$opts" "$dev" "$mnt"
done < /fstab

# reaping

reap() {
    while true; do
        wait
    done
}
trap reap CHLD
trap 'poweroff -f' USR1
trap 'reboot -f' INT

# time to yaklfs

while true; do
    /sbin/getty 38400 tty1
done
