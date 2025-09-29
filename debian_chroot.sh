echo "Mounting filesystems. proc, sys, dev"

TARGET_DIR=debian_fs

sudo mount --rbind --make-rslave /dev ${TARGET_DIR}/dev/
sudo mount --rbind --make-rslave /sys ${TARGET_DIR}/sys/
sudo mount -t proc /proc ${TARGET_DIR}/proc
sudo chroot ${TARGET_DIR} /bin/bash --login 
