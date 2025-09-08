#-------------------------------------------------------------------------------
#
#
#-------------------------------------------------------------------------------
#
# This is a makefile fragment that defines the build of PDDF DRIVER
#

PDDF_GITREPO	?= file://$(MACHINEDIR)/pddf
PDDF_GITBRANCH	?= master

PDDF_VERSION=$(PDDF_GITBRANCH)

PDDF_BUILD_DIR	= $(MBUILDDIR)/pddf
PDDF_DIR		= $(PDDF_BUILD_DIR)/pddf-$(PDDF_VERSION)
PDDF_TARBALL	= pddf-$(MACHINE)-$(PDDF_VERSION).tar.gz

PDDF_SRCPATCHDIR	= $(PATCHDIR)/pddf
PDDF_PATCHDIR	= $(PDDF_BUILD_DIR)/patch
PDDF_DOWNLOAD_STAMP	= $(DOWNLOADDIR)/pddf-$(MACHINE)-download
PDDF_SOURCE_STAMP	= $(STAMPDIR)/pddf-source
PDDF_BUILD_STAMP	= $(STAMPDIR)/pddf-build
PDDF_INSTALL_STAMP	= $(STAMPDIR)/pddf-install
PDDF_STAMP		= $(PDDF_DOWNLOAD_STAMP) \
			  $(PDDF_SOURCE_STAMP) \
			  $(PDDF_BUILD_STAMP) \
			  $(PDDF_INSTALL_STAMP)

KERNELDIR               = $(MBUILDDIR)/kernel
#PDDF_PROGRAMS = pddf

PHONY += pddf pddf-source pddf-build \
	pddf-download-clean pddf-install pddf-clean

pddf: $(PDDF_STAMP)

#################################
# download: copy
#################################
DOWNLOAD += $(PDDF_DOWNLOAD_STAMP)
pddf-download: $(PDDF_DOWNLOAD_STAMP)
$(PDDF_DOWNLOAD_STAMP): $(PROJECT_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== ***** Getting PDDF DRIVER from local copy #####  ===="
	$(Q) mkdir -p $(DOWNLOADDIR)
	$(Q) mkdir -p $(DOWNLOADDIR)/pddf-$(PDDF_VERSION)
	$(Q) cp -rf $(MACHINEDIR)/pddf/* $(DOWNLOADDIR)/pddf-$(PDDF_VERSION)/
	$(Q) t=`pwd`; cd $(DOWNLOADDIR); tar -c --exclude .git -f - pddf-$(PDDF_VERSION) | gzip > $(PDDF_TARBALL); cd $$t
	$(Q) rm -rf $(DOWNLOADDIR)/pddf-$(PDDF_VERSION)
	$(Q) touch $@


DOWNLOAD_CLEAN += pddf-download-clean
pddf-download-clean:
		$(Q) rm -f $(DOWNLOADDIR)/$(PDDF_TARBALL)
		$(Q) rm -f $(PDDF_DOWNLOAD_STAMP)

#################################
#source: 
#################################
SOURCE += $(PDDF_SOURCE_STAMP)
pddf-source: $(PDDF_SOURCE_STAMP)
$(PDDF_SOURCE_STAMP): $(TREE_STAMP) | $(PDDF_DOWNLOAD_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== ***** Getting PDDF DRIVER from local copy #####  ===="
	$(Q) mkdir -p $(DOWNLOADDIR)
	$(Q) mkdir -p $(DOWNLOADDIR)/pddf-$(PDDF_VERSION)
	$(Q) cp -rf $(MACHINEDIR)/pddf/* $(DOWNLOADDIR)/pddf-$(PDDF_VERSION)/
	$(Q) t=`pwd`; cd $(DOWNLOADDIR); tar -c --exclude .git -f - pddf-$(PDDF_VERSION) | gzip > $(PDDF_TARBALL); cd $$t
	$(Q) rm -rf $(DOWNLOADDIR)/pddf-$(PDDF_VERSION)
	$(Q) echo "==== *****# Extracting upstream PDDF DRIVER *****# ===="
	$(Q) $(SCRIPTDIR)/extract-package $(PDDF_BUILD_DIR) $(DOWNLOADDIR)/$(PDDF_TARBALL)
	$(Q) touch $@

MACHINE_PDDF_PATCHDIR = $(shell test -d $(MACHINEDIR)/pddf && echo "$(MACHINEDIR)/pddf")
ifneq ($(MACHINE_PDDF_PATCHDIR),)
  MACHINE_PDDF_PATCHDIR_FILES = $(MACHINE_PDDF_PATCHDIR)/*
endif

ifndef MAKE_CLEAN
PDDF_NEW_FILES   = $(shell test -d $(PDDF_DIR) && test -f $(PDDF_INSTALL_STAMP) && \
          find -L $(PDDF_DIR) -mindepth 1 -newer $(PDDF_INSTALL_STAMP) -type f -print -quit 2>/dev/null)
endif

#################################
# build: 
#################################
pddf-build: $(PDDF_BUILD_STAMP)
$(PDDF_BUILD_STAMP): $(PDDF_SOURCE_STAMP) $(PDDF_NEW_FILES) | $(DEV_SYSROOT_INIT_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== *****# Building PDDF DRIVER*******# ==="
	$(Q) $(MAKE) -C $(PDDF_DIR) clean
	$(Q) PATH='$(CROSSBIN):$(PATH)'	$(MAKE) -C $(PDDF_DIR) \
		CROSS_COMPILE=$(CROSSPREFIX) CFLAGS="$(ONIE_CFLAGS)" \
		LDFLAGS="$(ONIE_LDFLAGS)"
	$(Q) touch $@
	$(Q) echo "==== *****# Building PDDF DRIVER Done *******# ==="

#################################
# install: 
#################################
pddf-install: $(PDDF_INSTALL_STAMP)
$(PDDF_INSTALL_STAMP): $(SYSROOT_INIT_STAMP) $(PDDF_BUILD_STAMP)
	$(Q) echo "==== *****# Installing PDDF DRIVER files *******# ==="
	$(Q) mkdir -p $(SYSROOTDIR)/lib/modules/generic/misc
	$(Q) find $(PDDF_DIR) -name *.ko | xargs cp -f -t $(SYSROOTDIR)/lib/modules/generic/misc;
	$(Q) find $(KERNELDIR) -name *.ko | xargs cp -f -t $(SYSROOTDIR)/lib/modules/generic/misc;
	$(Q) touch $@

USERSPACE_CLEAN += pddf-clean
pddf-clean:
	$(Q) rm -rf $(PDDF_BUILD_DIR)
	$(Q) rm -f $(PDDF_STAMP)
	$(Q) echo "=== Finished making $@ for $(PLATFORM)"

