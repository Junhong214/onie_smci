SHELL = bash
MACHINE_ROOT_DIR := $(abspath $(CURDIR)/)
ONIE_ROOT_DIR := $(abspath $(CURDIR)/../../)
BUILD_DIR := $(ONIE_ROOT_DIR)/build
ifeq ($(MACHINE),)
MACHINE := $(shell select i in $$(\ls -I Makefile); do echo $$i; break; done)
endif
BUILD_TYPE := $(shell grep BCM_BOARDTYPE $(MACHINE_ROOT_DIR)/$(MACHINE)/machine.make | awk -F"=" '{print $$2}' | xargs echo -n)

CC=$(MAKE) \
	-j16 \
	-C $(ONIE_ROOT_DIR)/build-config \
	MACHINEROOT=$(MACHINE_ROOT_DIR) \
	MACHINE=$(MACHINE) \
	BUILDTYPE=$(BUILD_TYPE)


CC1=$(MAKE) \
	-j1 \
	-C $(ONIE_ROOT_DIR)/build-config \
	MACHINEROOT=$(MACHINE_ROOT_DIR) \
	MACHINE=$(MACHINE) \
	BUILDTYPE=$(BUILD_TYPE)

default: all

kernel:
	@$(CC) kernel
	@$(CC1) sysroot-init
#	@-$(CC1) nos-download
	@$(CC1) grub
	@$(CC1) grub-host

recovery: kernel
	@$(CC) recovery-iso

#nos-download:
#	@$(CC1) nos-download

#nos: kernel
#	@$(CC) nos

all: recovery
	@$(CC) all

rk: rebuild-kernel
rebuild-kernel:
	@rm -rf $(BUILD_DIR)/$(MACHINE)_bde-r0/stamp/kernel*
	@make all

rr: rebuild-rootfs
rebuild-rootfs:
	@rm -rf $(BUILD_DIR)/$(MACHINE)_bde-r0/stamp/*sysroot*
	@make all

clean:
	@rm -R -f $(BUILD_DIR)/download/*$(MACHINE)
	@rm -R -f $(BUILD_DIR)/$(MACHINE)*
	@rm -R -f $(BUILD_DIR)/images/*$(MACHINE)-*
	@rm -R -f $(BUILD_DIR)/download/bcm-*

cleanall:
	@mv -v $(BUILD_DIR) $(BUILD_DIR)_temp 2>/dev/null;echo "moving.."
	@sudo ls $(BUILD)* >/dev/null
	@sudo rm $(BUILD_DIR)_temp -rf 2>/dev/null &

.PHONY: clean cleanall kernel recovery
