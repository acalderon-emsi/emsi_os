#!/bin/bash

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"

cd $SCRIPT_DIR

cp kernel-patch-5.4.299/sun8i-t113-s3-emsi.dts linux/arch/arm/boot/dts/
cp kernel-patch-5.4.299/sun8iw20p1-linux.dtsi  linux/arch/arm/boot/dts/

cp kernel-patch-5.4.299/config  linux/.config

patch -d linux -p1 <  kernel-patch-5.4.299/0001-emsi-dtb-reference.patch 

cd linux

make ARCH=arm CROSS_COMPILE=arm-linux-gnueabi- -j4
