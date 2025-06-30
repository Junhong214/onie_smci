#-------------------------------------------------------------------------------
#
#  Copyright (C) 2020 Alex Doyle <adoyle@nvidia.com>
#  Copyright (C) 2017 Curt Brune <curt@cumulusnetworks.com>
#
#  SPDX-License-Identifier:     GPL-2.0
#
#-------------------------------------------------------------------------------
#
# This is a makefile fragment that defines the build of yaml
#

YAML_VERSION		= 0.2.5
YAML_TARBALL		= yaml-$(YAML_VERSION).tar.gz
YAML_TARBALL_URLS	+= https://github.com/yaml/libyaml/releases/download/$(YAML_VERSION)
YAML_BUILD_DIR	= $(USER_BUILDDIR)/yaml
YAML_DIR		= $(YAML_BUILD_DIR)/yaml-$(YAML_VERSION)

YAML_DOWNLOAD_STAMP	= $(DOWNLOADDIR)/yaml-download
YAML_SOURCE_STAMP	= $(USER_STAMPDIR)/yaml-source
YAML_CONFIGURE_STAMP	= $(USER_STAMPDIR)/yaml-configure
YAML_BUILD_STAMP	= $(USER_STAMPDIR)/yaml-build
YAML_INSTALL_STAMP	= $(STAMPDIR)/yaml-install
YAML_STAMP		= $(YAML_SOURCE_STAMP) \
			  $(YAML_CONFIGURE_STAMP) \
			  $(YAML_BUILD_STAMP) \
			  $(YAML_INSTALL_STAMP)

PHONY += yaml yaml-download yaml-source \
	 yaml-configure yaml-build yaml-install yaml-clean \
	 yaml-download-clean

YAML_LIBS = libyaml-0.so.2 libyaml-0.so.2.0.9 libyaml.so

yaml: $(YAML_STAMP)

DOWNLOAD += $(YAML_DOWNLOAD_STAMP)
yaml-download: $(YAML_DOWNLOAD_STAMP)
$(YAML_DOWNLOAD_STAMP): $(PROJECT_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== Getting upstream yaml ===="
	$(Q) $(SCRIPTDIR)/fetch-package $(DOWNLOADDIR) $(UPSTREAMDIR) \
		$(YAML_TARBALL) $(YAML_TARBALL_URLS)
	$(Q) touch $@

SOURCE += $(YAML_SOURCE_STAMP)
yaml-source: $(YAML_SOURCE_STAMP)
$(YAML_SOURCE_STAMP): $(USER_TREE_STAMP) | $(YAML_DOWNLOAD_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== Extracting upstream yaml ===="
	$(Q) $(SCRIPTDIR)/extract-package $(YAML_BUILD_DIR) $(DOWNLOADDIR)/$(YAML_TARBALL)
	$(Q) touch $@

yaml-configure: $(YAML_CONFIGURE_STAMP)
$(YAML_CONFIGURE_STAMP): $(YAML_SOURCE_STAMP) \
				| $(DEV_SYSROOT_INIT_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "====  Configure yaml-$(YAML_VERSION) ===="
	$(Q) cd $(YAML_DIR) && PATH='$(CROSSBIN):$(PATH)'	\
		$(YAML_DIR)/configure				\
		--prefix=/					\
		--host=$(TARGET)				\
		CFLAGS="$(ONIE_CFLAGS)"                         \
                LDFLAGS="$(ONIE_LDFLAGS)"                       \
                $(ONIE_PKG_CONFIG)

	$(Q) touch $@

ifndef MAKE_CLEAN
YAML_NEW_FILES = $(shell test -d $(YAML_DIR) && test -f $(YAML_BUILD_STAMP) && \
	              find -L $(YAML_DIR) -newer $(YAML_BUILD_STAMP) -type f \
			\! -name symlinks \! -name symlinks.o -print -quit)
endif

yaml-build: $(YAML_BUILD_STAMP)
$(YAML_BUILD_STAMP): $(YAML_NEW_FILES) $(YAML_CONFIGURE_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "====  Building yaml-$(YAML_VERSION) ===="
	$(Q) PATH='$(CROSSBIN):$(PATH)'	$(MAKE) -C $(YAML_DIR)
	$(Q) PATH='$(CROSSBIN):$(PATH)' $(MAKE) -C $(YAML_DIR) DESTDIR=$(DEV_SYSROOT) install
	$(Q) for file in $(YAML_LIBS) ; do \
		chmod u+w -R $(DEV_SYSROOT)/lib/$$file ; \
	     done
	$(Q) touch $@

yaml-install: $(YAML_INSTALL_STAMP)
$(YAML_INSTALL_STAMP): $(SYSROOT_INIT_STAMP) $(YAML_BUILD_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== Installing yaml in $(SYSROOTDIR) ===="
	$(Q) for file in $(YAML_LIBS) ; do \
		cp -av $(DEV_SYSROOT)/lib/$$file $(SYSROOTDIR)/lib/ ; \
	     done
	$(Q) touch $@

USER_CLEAN += yaml-clean
yaml-clean:
	$(Q) rm -rf $(YAML_BUILD_DIR)
	$(Q) rm -f $(YAML_STAMP)
	$(Q) echo "=== Finished making $@ for $(PLATFORM)"

DOWNLOAD_CLEAN += yaml-download-clean
yaml-download-clean:
	$(Q) rm -f $(YAML_DOWNLOAD_STAMP) $(DOWNLOADDIR)/yaml*

#-------------------------------------------------------------------------------
#
# Local Variables:
# mode: makefile-gmake
# End:
