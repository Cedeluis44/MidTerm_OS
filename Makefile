obj-m += sysinfo_chardev.o
KDIR ?= ../kernel_lab/linux
ARCH ?= arm64
CROSS_COMPILE ?= aarch64-linux-gnu
all:
	$(MAKE) -C $(KDIR) M=$(PWD) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) modules
clean:
	$(MAKE) -C $(KDIR) M=$(PWD) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) clean