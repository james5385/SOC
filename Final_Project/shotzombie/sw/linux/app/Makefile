# cross build:  make CC=arm-linux-gnueabihf-gcc
# (PetaLinux: petalinux-create -t apps -n zombie-bridge --enable, then copy zombie_bridge.c
#  and ../driver/shotzombie_uapi.h into the recipe's files/ directory)
CC     ?= gcc
CFLAGS ?= -O2 -Wall -Wextra -std=gnu99

zombie_bridge: zombie_bridge.c ../driver/shotzombie_uapi.h
	$(CC) $(CFLAGS) -I../driver -I. -o $@ zombie_bridge.c

clean:
	rm -f zombie_bridge
