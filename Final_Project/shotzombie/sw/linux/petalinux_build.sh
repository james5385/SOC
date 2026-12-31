#!/bin/bash
# Build the ShotZombie Linux image with PetaLinux 2018.3 (run on the Ubuntu
# build host, NOT on Windows).
#
#   source /opt/petalinux/2018.3/settings.sh
#   ./petalinux_build.sh <path-to>/shotzombie.hdf
#
# Result (copy to the FAT partition of the SD card):
#   zombie-plnx/images/linux/BOOT.BIN  and  image.ub
set -e
HDF=$(readlink -f "${1:?usage: $0 shotzombie.hdf}")
HERE=$(cd "$(dirname "$0")" && pwd)
PRJ=zombie-plnx

petalinux-create -t project --template zynq -n $PRJ
cd $PRJ
mkdir -p hdf && cp "$HDF" hdf/
petalinux-config --get-hw-description=hdf --silentconfig

# kernel module
petalinux-create -t modules -n shotzombie --enable --force
M=project-spec/meta-user/recipes-modules/shotzombie/files
cp "$HERE/driver/shotzombie.c" "$HERE/driver/shotzombie_uapi.h" "$HERE/driver/Makefile" $M/
sed -i 's/SRC_URI = "file:\/\/Makefile \\/SRC_URI = "file:\/\/Makefile file:\/\/shotzombie_uapi.h \\/' \
    project-spec/meta-user/recipes-modules/shotzombie/shotzombie.bb

# user space bridge
petalinux-create -t apps -n zombie-bridge --template c --enable --force
A=project-spec/meta-user/recipes-apps/zombie-bridge
cp "$HERE/app/zombie_bridge.c" $A/files/zombie-bridge.c
cp "$HERE/driver/shotzombie_uapi.h" $A/files/
cat > $A/files/Makefile <<'EOF'
APP = zombie-bridge
all: $(APP)
$(APP): zombie-bridge.c shotzombie_uapi.h
	$(CC) $(CFLAGS) $(LDFLAGS) -I. -o $@ zombie-bridge.c
clean:
	rm -f $(APP)
EOF
sed -i 's/SRC_URI = "file:\/\/zombie-bridge.c \\/SRC_URI = "file:\/\/zombie-bridge.c file:\/\/shotzombie_uapi.h \\/' \
    $A/zombie-bridge.bb

# device tree fragment
cp "$HERE/driver/system-user.dtsi" project-spec/meta-user/recipes-bsp/device-tree/files/system-user.dtsi

petalinux-build
petalinux-package --boot --fsbl images/linux/zynq_fsbl.elf --fpga images/linux/system.bit --u-boot --force
echo "== copy images/linux/BOOT.BIN and images/linux/image.ub to the SD card =="
echo "== on the board:  modprobe shotzombie && zombie-bridge &        =="
