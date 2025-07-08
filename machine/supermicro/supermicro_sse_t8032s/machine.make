# T8032S
# CPU Module: Intel Broadwell-DE
ONIE_BUILD_MACHINE = Supermicro-SSE-T8032S

ONIE_ARCH ?= x86_64
SWITCH_ASIC_VENDOR = bcm
TARGET 	= $(ARCH)-onie-linux-uclibc
VENDOR_REV ?= 0
UEFI_ENABLE = yes

# Translate hardware revision to ONIE hardware revision
ifeq ($(VENDOR_REV),0)
  MACHINE_REV = 0
else
  $(warning Unknown VENDOR_REV '$(VENDOR_REV)' for MACHINE '$(MACHINE)')
  $(error Unknown VENDOR_REV)
endif

# Vendor ID -- IANA Private Enterprise Number:
# http://www.iana.org/assignments/enterprise-numbers
VENDOR_ID = 5593

# This platform requires the PXE_EFI64 installer
PXE_EFI64_ENABLE = yes

# Skip the i2ctools and the onie-syseeprom command for this platform
I2CTOOLS_ENABLE = no
I2CTOOLS_SYSEEPROM = yes

# Set the desired kernel version.
LINUX_VERSION		= 6.1
LINUX_MINOR_VERSION	= 1

# BCM
# Include BCM SDK
BCM_ENABLE = yes
BCM_GITREPO             ?= git@gitlab.supermicro.com:hw2_sw/network/broadcom_hsdk.git
BCM_GITBRANCH           ?= hsdk
BCM_LINUX_DIR           ?= onie

# OEM Driver
PLATFORM_DRIVER_ENABLE = no
SWPS_ENABLE = no
# BIOS Flash tool
BIOS_FLASH_TOOL = no  #need glibc
# CPLD flash tool
CPLD_ENABLE = no
# Sonic PDDF
PDDF_ENABLE = yes

# IPMITOOL
IPMITOOL_ENABLE = yes

#
# Console parameters can be defined here
# - default values are in build-config/arch/x86_64.make
# - template files are build-config/recovery/syslinux.cfg and build-config/recovery/grub-pxe.cfg
#
CONSOLE_FLAG = 1
CONSOLE_DEV = 0

#
# rootdelay parameter (only for nos)
#
ROOTDELAY = 5

#-------------------------------------------------------------------------------
#
# Local Variables:
# mode: makefile-gmake
# End:
