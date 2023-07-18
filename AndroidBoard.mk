LOCAL_PATH := $(call my-dir)

#----------------------------------------------------------------------
# Host compiler configs
#----------------------------------------------------------------------
SOURCE_ROOT := $(shell pwd)
TARGET_HOST_COMPILER_PREFIX_OVERRIDE := prebuilts/gcc/linux-x86/host/x86_64-linux-glibc2.17-4.8/bin/x86_64-linux-
TARGET_HOST_CC_OVERRIDE := $(TARGET_HOST_COMPILER_PREFIX_OVERRIDE)gcc
TARGET_HOST_CXX_OVERRIDE := $(TARGET_HOST_COMPILER_PREFIX_OVERRIDE)g++
TARGET_HOST_AR_OVERRIDE := $(TARGET_HOST_COMPILER_PREFIX_OVERRIDE)ar
TARGET_HOST_LD_OVERRIDE := $(TARGET_HOST_COMPILER_PREFIX_OVERRIDE)ld

#----------------------------------------------------------------------
# Compile (L)ittle (K)ernel bootloader and the nandwrite utility
#----------------------------------------------------------------------
ifneq ($(strip $(TARGET_NO_BOOTLOADER)),true)
ifneq ($(strip $(TARGET_SIGNONLY_BOOTLOADER)),true)

# Compile
include bootable/bootloader/edk2/AndroidBoot.mk

$(INSTALLED_BOOTLOADER_MODULE): $(TARGET_EMMC_BOOTLOADER) | $(ACP)
else
TARGET_EMMC_BOOTLOADER := $(TARGET_BOARD_UNSIGNED_ABL_DIR)/unsigned_abl.elf
SIGN_ABL := $(PRODUCT_OUT)/abl.elf
SECTOOLSV2_BIN := $(QCPATH)/sectools/Linux/sectools
define sec-image-generate
        echo "Generating signed appsbl using secimagev2 tool"
        rm -rf $(PRODUCT_OUT)/abl.elf
        ( $(SECTOOLSV2_BIN) secure-image $(TARGET_EMMC_BOOTLOADER) \
                --outfile $(PRODUCT_OUT)/abl.elf \
                --image-id ABL \
                --security-profile $(SECTOOLS_SECURITY_PROFILE) \
                --sign \
                --signing-mode TEST \
                > $(PRODUCT_OUT)/secimage.log 2>&1 )
        echo "Completed secimagev2 signed appsbl (ABL) (logs in $(PRODUCT_OUT)/secimage.log)"
endef

$(SIGN_ABL): $(TARGET_EMMC_BOOTLOADER)
	$(call sec-image-generate)
$(INSTALLED_BOOTLOADER_MODULE): $(SIGN_ABL) | $(ACP)
endif
	$(transform-prebuilt-to-target)
$(BUILT_TARGET_FILES_PACKAGE): $(INSTALLED_BOOTLOADER_MODULE)

droidcore: $(INSTALLED_BOOTLOADER_MODULE)
droidcore-unbundled: $(INSTALLED_BOOTLOADER_MODULE)
endif

#----------------------------------------------------------------------
# Compile Linux Kernel
#----------------------------------------------------------------------
ifeq ($(TARGET_KERNEL_VERSION), 5.4)
ifeq ($(KERNEL_DEFCONFIG),)
     KERNEL_DEFCONFIG := vendor/monaco-debug_defconfig
endif
include device/qcom/kernelscripts/kernel_definitions.mk
endif

#----------------------------------------------------------------------
# Copy additional target-specific files
#----------------------------------------------------------------------
include $(CLEAR_VARS)
LOCAL_MODULE       := init.target.rc
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES    := $(LOCAL_MODULE)
LOCAL_MODULE_PATH  := $(TARGET_OUT_VENDOR_ETC)/init/hw
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE       := gpio-keys.kl
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES    := $(LOCAL_MODULE)
LOCAL_MODULE_PATH  := $(TARGET_OUT_KEYLAYOUT)
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE       := qpnp_pon.kl
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES    := $(LOCAL_MODULE)
LOCAL_MODULE_PATH  := $(TARGET_OUT_KEYLAYOUT)
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE       := monaco_quickboot.rc
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES    := $(LOCAL_MODULE)
LOCAL_MODULE_PATH  := $(TARGET_OUT_VENDOR_ETC)/init
include $(BUILD_PREBUILT)

ifeq ($(strip $(BOARD_DYNAMIC_PARTITION_ENABLE)),true)
include $(CLEAR_VARS)
LOCAL_MODULE       := fstab.qcom
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
ifeq ($(TARGET_KERNEL_VERSION), 5.15)
ifeq ($(ENABLE_AB), true)
LOCAL_SRC_FILES    := fstabs-5.15/fstab_AB_dynamic_partition.qti
else
LOCAL_SRC_FILES    := fstabs-5.15/fstab_non_AB_dynamic_partition.qti
endif
else
ifeq ($(ENABLE_AB), true)
LOCAL_SRC_FILES    := fstabs-5.4/fstab_AB_dynamic_partition.qti
else
LOCAL_SRC_FILES    := fstabs-5.4/fstab_non_AB_dynamic_partition.qti
endif
endif

LOCAL_MODULE_PATH  := $(TARGET_OUT_VENDOR_ETC)
include $(BUILD_PREBUILT)

else
include $(CLEAR_VARS)
LOCAL_MODULE       := fstab.qcom
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
ifeq ($(TARGET_KERNEL_VERSION), 5.15)
ifeq ($(ENABLE_AB), true)
LOCAL_SRC_FILES    := fstabs-5.15/fstab_AB_variant.qti
else
LOCAL_SRC_FILES    := fstabs-5.15/fstab_non_AB_variant.qti
endif
else
ifeq ($(ENABLE_AB), true)
LOCAL_SRC_FILES    := fstabs-5.4/fstab_AB_variant.qti
else
LOCAL_SRC_FILES    := fstabs-5.4/fstab_non_AB_variant.qti
endif
LOCAL_MODULE_PATH  := $(TARGET_OUT_VENDOR_ETC)
include $(BUILD_PREBUILT)
endif
endif
# Runtime Resource Overlay package definition
include $(CLEAR_VARS)

LOCAL_VENDOR_MODULE := true
LOCAL_CERTIFICATE := platform
LOCAL_MANIFEST_FILE := frameworks/AndroidManifest.xml
LOCAL_RESOURCE_DIR := $(LOCAL_PATH)/frameworks/res
LOCAL_PACKAGE_NAME := FrameworksResTargetGo
LOCAL_SDK_VERSION := current

include $(BUILD_RRO_PACKAGE)

ifneq ($(BOARD_VCOMMON_DIR), )
   include $(BOARD_VCOMMON_DIR)/MergeConfig.mk
else
   include device/qcom/vendor-common/MergeConfig.mk
endif # BOARD_VCOMMON_DIR

include $(CLEAR_VARS)
LOCAL_MODULE       := qbg_coproc_fstab.qti
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES    := qbg_coproc_fstab.qti
LOCAL_MODULE_PATH  := $(TARGET_OUT_VENDOR_ETC)
include $(BUILD_PREBUILT)

ifeq ($(TARGET_USES_QSSI), true)
include device/qcom/vendor-common/MergeConfig.mk
endif

#----------------------------------------------------------------------
# Radio image
#----------------------------------------------------------------------
ifeq ($(ADD_RADIO_FILES), true)
radio_dir := $(LOCAL_PATH)/radio
RADIO_FILES := $(shell cd $(radio_dir) ; ls)
$(foreach f, $(RADIO_FILES), \
	$(call add-radio-file,radio/$(f)))
endif

#----------------------------------------------------------------------
# wlan specific
#----------------------------------------------------------------------
ifeq ($(strip $(BOARD_HAS_QCOM_WLAN)),true)
ifneq ($(BOARD_WLAN_DIR), )
   include $(BOARD_WLAN_DIR)/monaco/AndroidBoardWlan.mk
else
   include device/qcom/wlan/monaco/AndroidBoardWlan.mk
endif # BOARD_WLAN_DIR
endif # BOARD_HAS_QCOM_WLAN


#----------------------------------------------------------------------
# Configs common to AndroidBoard.mk for all targets
#----------------------------------------------------------------------
ifneq ($(BOARD_OPENSOURCE_DIR), )
   include $(BOARD_OPENSOURCE_DIR)/core-utils/build/AndroidBoardCommon.mk
else
   include vendor/qcom/opensource/core-utils/build/AndroidBoardCommon.mk
endif # BOARD_OPENSOURCE_DIR

# override default make with prebuilt make path (if any)
#----------------------------------------------------------------------
ifneq (, $(wildcard $(shell pwd)/prebuilts/build-tools/linux-x86/bin/make))
    MAKE := $(shell pwd)/prebuilts/build-tools/linux-x86/bin/$(MAKE)
endif
