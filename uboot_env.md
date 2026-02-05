setenv bootdelay 2
setenv mmc_dev 0
setenv mmc_boot_part 1

setenv kernel uImage

setenv kernel_addr_r 0x41800000
setenv fdt_addr_r 0x43000000
setenv initrd_addr_r 0x44000000

setenv load_dtb    "fatload mmc ${mmc_dev}:${mmc_boot_part} ${fdt_addr_r} sun8i-t113s-emsi-gateway.dtb"
setenv load_kernel "fatload mmc ${mmc_dev}:${mmc_boot_part} ${kernel_addr_r} ${kernel}"
setenv load_initrd "fatload mmc ${mmc_dev}:${mmc_boot_part} ${initrd_addr_r} initrd.uimg"

setenv boot_mmc "run load_dtb; run load_kernel; run load_initrd; bootm ${kernel_addr_r} ${initrd_addr_r} ${fdt_addr_r}"
setenv bootargs "mem=128M  console=ttyS3,115200n8"

print bootargs
print load_dtb
print load_kernel
print load_initrd 
print boot_mmc


bootargs=mem=128M  console=ttyS3,115200n8
load_dtb=fatload mmc 0:1 0x43000000 sun8i-t113s-emsi-gateway.dtb
load_kernel=fatload mmc 0:1 0x41800000 zImage
load_initrd=fatload mmc 0:1 0x44000000 initrd.uimg
boot_mmc=run load_dtb; run load_kernel; run load_initrd; bootz 0x41800000 0x44000000 0x43000000

