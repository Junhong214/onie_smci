#-------------------------------------------------------------------------------
#
#-------------------------------------------------------------------------------
#
# makefile fragment that defines the download of the kernel version
#
#-------------------------------------------------------------------------------
# Need the Linux kernel downloaded before building xtools

#$(Q) echo "Including bcm-download.make"

ifeq ($(BCM_GITREPO),)
	$(error BCM_GITREPO no defined)
	$(Q) echo "Error BCM(1)"
endif

ifeq ($(BCM_GITBRANCH),)
	$(error BCM_GITBRANCH no defined)
	$(Q) echo "Error BCM(2)"
endif

ifeq ($(BCM_GITTAG),)
BCM_VERSION=$(BCM_GITBRANCH)
else
BCM_VERSION=$(BCM_GITTAG)
endif

BCM_TARBALL     	= bcm-$(BCM_VERSION).tar.gz
BCM_DOWNLOAD_STAMP 	= $(DOWNLOADDIR)/bcm-$(BCM_VERSION)-download
BCM_STAMP               += $(BCM_DOWNLOAD_STAMP)

PHONY += bcm-download bcm-download-clean

DOWNLOAD += $(BCM_DOWNLOAD_STAMP)
bcm-download: $(BCM_DOWNLOAD_STAMP)
$(BCM_DOWNLOAD_STAMP): $(PROJECT_STAMP)
	$(Q) rm -f $@ && eval $(PROFILE_STAMP)
	$(Q) echo "==== Getting bcm from GIT repository ===="
	$(Q) mkdir -p $(DOWNLOADDIR)
	$(Q) t=`pwd`; cd $(DOWNLOADDIR); git clone $(BCM_GITREPO) bcm-$(BCM_VERSION) -b $(BCM_GITBRANCH); cd $$t
ifneq ($(BCM_GITTAG),)
	$(Q) t=`pwd`; cd $(DOWNLOADDIR)/bcm-$(BCM_VERSION); git checkout $(BCM_GITTAG); cd $$t
endif
	$(Q) t=`pwd`; cd $(DOWNLOADDIR); tar -c --exclude .git -f - bcm-$(BCM_VERSION) | gzip > $(BCM_TARBALL); cd $$t
	$(Q) rm -rf $(DOWNLOADDIR)/bcm-$(BCM_VERSION)
	$(Q) touch $@
	$(warning ==== Getting bcm from GIT repository ====)

DOWNLOAD_CLEAN += bcm-download-clean
bcm-download-clean:
	$(Q) rm -f $(DOWNLOADDIR)/$(BCM_TARBALL)
	$(Q) rm -f $(BCM_DOWNLOAD_STAMP)

#-------------------------------------------------------------------------------
#
# Local Variables:
# mode: makefile-gmake
# End:
