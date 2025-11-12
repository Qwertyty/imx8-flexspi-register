# Warning flags
WARN := -W -Wstrict-prototypes -Wmissing-prototypes

# Module name and objects
obj-m += flexspi.o
flexspi-objs := fsl_flexspi.o bsp_norflash.o

# Kernel source path (must be ARM64 kernel tree)
KDIR ?= /path/kernel

# Cross-compilation setup (adjust path if needed)

# Debug flags (optional)
# CFLAGS_mpcie.o := -g
# CFLAGS_MODULE += -g

all:
	@echo "Building ARM64 module on $(shell uname -m) host..."
	$(MAKE) $(WARN) -C $(KDIR) M=$(shell pwd) modules

clean:
	rm -rf $(wildcard *.o *.ko mo* Mo* *.mod.c *.order *.symvers .tmp_versions)
