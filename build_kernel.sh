#!/bin/bash

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"

cd $SCRIPT_DIR

cp linux-patch-6.16.9/sun8i-t113s-emsi-gateway.dts linux/arch/arm/boot/dts/allwinner
cp linux-patch-6.16.9/sunxi-d1s-t113-emsi.dtsi     linux/arch/arm/boot/dts/allwinner
cp linux-patch-6.16.9/sunxi-d1s-t113.dtsi          linux/arch/riscv/boot/dts/allwinner
# cp linux-patch-6.16.9/config  linux/.config

patch -d linux -p1 <  linux-patch-6.16.9/0001-emsi-dtb-reference.patch 

cd linux
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabi- menuconfig
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabi- zImage dtbs modules -j4

cd $SCRIPT_DIR

LOAD_ADDR=0x41800000
ENTRY_ADDR=0x41800000

mkimage -A arm -O linux -T kernel -C none \
  -a $LOAD_ADDR -e $ENTRY_ADDR \
  -n "EMSI Linux Kernel (T113-S3)" \
  -d ./linux/arch/arm/boot/zImage uImage
echo "EMSI Linux Kernel (T113-S3)" : uImage
