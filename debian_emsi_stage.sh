#!/bin/bash

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"

cd $SCRIPT_DIR

TARGET_DIR=debian_fs

sudo mount --rbind --make-rslave /dev ${TARGET_DIR}/dev/
sudo mount --rbind --make-rslave /sys ${TARGET_DIR}/sys/
sudo mount -t proc /proc ${TARGET_DIR}/proc

cp scripts/debian_emsi.sh ${TARGET_DIR}/tmp
sudo chmod +x ${TARGET_DIR}/tmp/debian_emsi.sh
sudo chroot $TARGET_DIR /tmp/debian_emsi.sh

