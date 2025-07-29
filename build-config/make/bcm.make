#-------------------------------------------------------------------------------
#
#
#-------------------------------------------------------------------------------
#
# This is a makefile fragment that defines the build of bcm
#
BCM_BUILD_DIR		= $(MBUILDDIR)/bcm
BCM_DIR			= $(BCM_BUILD_DIR)/bcm-$(BCM_VERSION)
BCM_TARBALL		= bcm-$(BCM_VERSION).tar.gz
BCM_SRCPATCHDIR		= $(PATCHDIR)/bcm
BCM_PATCHDIR		= $(BCM_BUILD_DIR)/patch
BCM_SOURCE_STAMP	= $(STAMPDIR)/bcm-source
BCM_PATCH_STAMP		= $(STAMPDIR)/bcm-patch
BCM_BUILD_STAMP		= $(STAMPDIR)/bcm-build
BCM_INSTALL_STAMP	= $(STAMPDIR)/bcm-install
BCM_STAMP		+= $(BCM_SOURCE_STAMP) \
			  $(BCM_PATCH_STAMP) \
			  $(BCM_BUILD_STAMP) \
			  $(BCM_INSTALL_STAMP)
BCM_PROGRAMS = bcm.user linux-kernel-bde.ko linux-user-bde.ko linux_ngbde.ko linux_ngknet.ko linux-bcm-knet.ko netserve
PHONY += bcm bcm-source bcm-patch \
	bcm-build bcm-install bcm-clean
MACHINE_BCM_PATCHDIR = $(shell \
			   test -d $(MACHINEDIR)/bcm/patch && \
			   echo "$(MACHINEDIR)/bcm/patch")
ifneq ($(MACHINE_BCM_PATCHDIR),)
  MACHINE_BCM_PATCHDIR_FILES = $(MACHINE_BCM_PATCHDIR)/*
endif
MACHINE_BCM_CONFDIR = $(shell \
				test -d $(MACHINEDIR)/bcm/conf && \
				echo "$(MACHINEDIR)/bcm/conf")
ifneq ($(MACHINE_BCM_CONFDIR),)
  MACHINE_BCM_CONFDIR_FILES = $(MACHINE_BCM_CONFDIR)/*
endif
bcm: $(BCM_DOWNLOAD_STAMP) $(BCM_STAMP)
SOURCE += $(BCM_PATCH_STAMP)
bcm-source: $(BCM_SOURCE_STAMP)
$(BCM_SOURCE_STAMP): $(MACHINE_BCM_PATCHDIR_FILES) $(TREE_STAMP) | $(BCM_DOWNLOAD_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== Extracting upstream bcm ===="
	$(Q) $(SCRIPTDIR)/extract-package $(BCM_BUILD_DIR) $(DOWNLOADDIR)/$(BCM_TARBALL)
	$(Q) touch $@
bcm-patch: $(BCM_PATCH_STAMP)
$(BCM_PATCH_STAMP): $(BCM_SOURCE_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
ifneq ($(MACHINE_BCM_PATCHDIR),)
	$(Q) echo "==== Patching bcm ===="
	$(Q) mkdir -p $(BCM_PATCHDIR)
	$(Q) [ -r $(MACHINE_BCM_PATCHDIR)/series ] || \
		(echo "Unable to bcm patch series: $(MACHINE_BCM_PATCHDIR)/series" && \
		exit 1)
	$(Q) cat $(MACHINE_BCM_PATCHDIR)/series >> $(BCM_PATCHDIR)/series
	$(Q) $(SCRIPTDIR)/cp-machine-patches $(BCM_PATCHDIR) $(MACHINE_BCM_PATCHDIR)/series	\
		$(MACHINE_BCM_PATCHDIR) $(MACHINEROOT)/bcm
	$(Q) $(SCRIPTDIR)/apply-patch-series $(BCM_PATCHDIR)/series $(BCM_DIR)
endif
	$(Q) touch $@
bcm-build: $(BCM_BUILD_STAMP)
$(BCM_BUILD_STAMP): $(YAML_INSTALL_STAMP) $(BCM_PATCH_STAMP) $(BCM_NEW_FILES)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== Building bcm sdk ==="
	$(Q) PATH='$(CROSSBIN):$(PATH)' $(MAKE) -j1 -C $(BCM_DIR)/systems/linux/user/$(BCM_LINUX_DIR) \
		LKM_BUILD_INFO=" "  \
		YAML="$(DEV_SYSROOT)" \
		KERNDIR=$(MBUILDDIR)/kernel/linux \
		CROSS_COMPILE=$(CROSSPREFIX)
	$(Q) echo "==== Build tools/led/cmicx by arm-linux-gnneabi ==="
	$(Q) SDK=$(BCM_DIR) $(MAKE) -C $(BCM_DIR)/tools/led/cmicx
	$(Q) touch $@
	$(warning ==== bcm-build finished ====)
bcm-install: $(BCM_INSTALL_STAMP)
$(BCM_INSTALL_STAMP): $(SYSROOT_INIT_STAMP) $(BCM_BUILD_STAMP) $(MACHINE_BCM_CONFDIR_FILES)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) rm -rf $(BCM_BUILD_DIR)/bcm-onie
	$(Q) mkdir -p $(BCM_BUILD_DIR)/bcm-onie
	$(Q) for file in $(BCM_PROGRAMS); do \
		 cp -L $(BCM_DIR)/systems/linux/user/$(BCM_LINUX_DIR)/$$file $(BCM_BUILD_DIR)/bcm-onie ; \
	     done
	$(Q) cp -rf $(MACHINEDIR)/bcm/conf/* $(BCM_BUILD_DIR)/bcm-onie
	$(Q) cp -vf $(BCM_DIR)/tools/led/cmicx/custom_led.bin $(BCM_BUILD_DIR)/bcm-onie
	$(Q) cp -rf $(BCM_BUILD_DIR)/bcm-onie $(SYSROOTDIR)
	$(Q) mkdir -p $(SYSROOTDIR)/lib/modules/generic/misc
	$(Q) find $(SYSROOTDIR)/bcm-onie -name "*.ko" -exec mv -f -v {} $(SYSROOTDIR)/lib/modules/generic/misc/ \;
	$(Q) touch $@
	$(warning ==== bcm-install finished ====)
USERSPACE_CLEAN += bcm-clean
bcm-clean:
	$(Q) rm -rf $(BCM_BUILD_DIR)
	$(Q) rm -f $(BCM_STAMP)
	$(Q) echo "=== Finished making $@ for $(PLATFORM)"
#-------------------------------------------------------------------------------
#
# Local Variables:
# mode: makefile-gmake
# End:
#
