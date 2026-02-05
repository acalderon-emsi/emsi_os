#!/bin/bash

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
cd $SCRIPT_DIR

TARGET_DIR=debian_fs

./debian_umount.sh

sudo mksquashfs ${TARGET_DIR} debian.lz4.squashfs -b 256k  -comp lz4 -Xhc

