# ShotZombie out-of-tree kernel module
#
#   make KERNEL_SRC=<petalinux-project>/build/tmp/work-shared/plnx-zynq7/kernel-source \
#        ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf-
#
# Inside a PetaLinux module recipe (petalinux-create -t modules -n shotzombie)
# the variables are provided by the build system; just copy shotzombie.c,
# shotzombie_uapi.h and this Makefile into project-spec/meta-user/recipes-modules/shotzombie/files/

obj-m := shotzombie.o

KERNEL_SRC ?= /lib/modules/$(shell uname -r)/build
SRC := $(shell pwd)

all:
	$(MAKE) -C $(KERNEL_SRC) M=$(SRC) modules

modules_install:
	$(MAKE) -C $(KERNEL_SRC) M=$(SRC) modules_install

clean:
	rm -f *.o *~ core .depend .*.cmd *.ko *.mod.c
	rm -f Module.markers Module.symvers modules.order
	rm -rf .tmp_versions Modules.symvers
