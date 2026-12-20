TOP_MEM_VERSION = 1.0
TOP_MEM_SITE = $(BR2_EXTERNAL_KAIJU_PATH)/package/top-mem/src
TOP_MEM_SITE_METHOD = local
TOP_MEM_LICENSE = GPL-2.0

define TOP_MEM_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) $(TARGET_LDFLAGS) -o $(@D)/test_top_mem $(@D)/test_top_mem.c
endef

define TOP_MEM_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/test_top_mem $(TARGET_DIR)/usr/bin/test_top_mem
endef

$(eval $(kernel-module))
$(eval $(generic-package))
