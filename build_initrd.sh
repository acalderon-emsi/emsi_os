#!/bin/bash

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
cd $SCRIPT_DIR

mkimage -A arm -T ramdisk -C none \
  -d debian/debian_fs/boot/initrd.img-monolithic initrd.uimg
echo "EMSI Linux RAMDISK (T113-S3)" : initrd.uimg


