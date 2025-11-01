!/bin/bash

TARGET_DIR=debian_fs

./debian_umount.sh

sudo mksquashfs ${TARGET_DIR} debian.squashfs -b 256k
