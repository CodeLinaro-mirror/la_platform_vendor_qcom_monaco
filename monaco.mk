TARGET_USES_NQ_NFC := false
TARGET_USES_AOSP_NFC := true

WEAR_OS_BUILD_SYSTEM_ENABLED := false
TARGET_USE_WEAR_QC_BT_STACK := false
TARGET_BOARD_PLATFORM := monaco
SOC_MANUFACTURER = QTI
SOC_MODEL = monaco
# Set SoC manufacturer property
PRODUCT_PROPERTY_OVERRIDES += \
    ro.soc.manufacturer = $(SOC_MANUFACTURER)
# Set SoC model property
PRODUCT_PROPERTY_OVERRIDES += \
    ro.soc.model = $(SOC_MODEL)

TARGET_DEVICE := monaco
TARGET_BOARD_PLATFORM := monaco

BOARD_COMMON_DIR := device/qcom/common/monaco
BOARD_SEPOLICY_DIR := device/qcom/sepolicy/monaco
BOARD_VSEPOLICY_DIR := device/qcom/sepolicy_vndr/monaco
BOARD_BT_DIR := hardware/qcom/monaco/bt
BOARD_WLAN_DIR := device/qcom/wlan/monaco
BOARD_DLKM_DIR := $(BOARD_COMMON_DIR)/dlkm
BOARD_DISPLAY_HAL := hardware/qcom/monaco/display
BOARD_VCOMMON_DIR := device/qcom/vendor-common/monaco
QC_HARDWARE_ROOT := hardware/qcom/monaco
QC_PROP_ROOT := vendor/qcom/proprietary/monaco
QCPATH := vendor/qcom/proprietary/monaco
QCPATH_COMMONSYS := $(QC_PROP_ROOT)/commonsys
BOARD_OPENSOURCE_DIR := vendor/qcom/opensource/monaco
QCOM_MEDIA_ROOT := hardware/qcom/monaco/media
BOARD_GPS_DIR := hardware/qcom/monaco/gps
BOARD_NXP_DIR := vendor/nxp/opensource/monaco
QCOM_WLAN_ROOT := hardware/qcom/monaco/wlan
VENDOR_OPENSOURCE_DIR := vendor/qcom/opensource/monaco
VENDOR_COMMON_DIR := device/qcom/common/monaco

#Add soongnamepaces for co-existence projects
PRODUCT_SOONG_NAMESPACES += \
    vendor/qcom/opensource/monaco \
    device/qcom/monaco \
    hardware/qcom/monaco \
    vendor/qcom/proprietary/monaco \
    device/qcom/common/monaco \
    device/qcom/vendor-common/monaco \
    hardware/qcom/monaco/bootctrl \
    hardware/qcom/monaco/display \
    hardware/qcom/monaco/display/gralloc \
    hardware/qcom/monaco/gps \
    hardware/qcom/monaco/json-c \
    hardware/qcom/monaco/media \
    hardware/qcom/monaco/thermal \
    hardware/qcom/monaco/wlan \
    hardware/qcom/monaco/wlan/cld80211-lib \
    vendor/qcom/opensource/monaco/data-ipa-cfg-mgr \
    vendor/qcom/opensource/monaco/location \
    vendor/qcom/opensource/monaco/dataservices \
    vendor/qcom/opensource/monaco/interfaces \
    vendor/qcom/opensource/monaco/audio-hal/st-hal \
    vendor/qcom/opensource/monaco/audio-hal/primary-hal \
    vendor/qcom/opensource/monaco/bluetooth \
    vendor/qcom/opensource/monaco/commonsys/dpm \
    vendor/qcom/opensource/monaco/commonsys/dataservices \
    vendor/qcom/opensource/monaco/commonsys/bluetooth \
    vendor/qcom/opensource/monaco/commonsys-intf/bluetooth \
    vendor/qcom/opensource/monaco/commonsys-intf/display \
    vendor/qcom/opensource/commonsys-intf/display/services/config \
    vendor/qcom/opensource/monaco/core-utils \
    vendor/qcom/opensource/monaco/dpm \
    vendor/qcom/opensource/monaco/healthd-ext \
    vendor/qcom/opensource/monaco/mmc-utils \
    vendor/qcom/opensource/monaco/pal \
    vendor/qcom/opensource/monaco/power \
    vendor/qcom/opensource/monaco/recovery-ext \
    vendor/qcom/opensource/monaco/time-services \
    vendor/qcom/opensource/monaco/tinyalsa \
    vendor/qcom/opensource/monaco/tinycompress \
    vendor/qcom/opensource/monaco/usb \
    vendor/qcom/opensource/monaco/wlan//utils/sigma-dut \
    vendor/qcom/opensource/monaco/thermal-engine \
    vendor/qcom/opensource/monaco/agm \
    vendor/qcom/opensource/monaco/vibrator \
    vendor/nxp/opensource/monaco/hidlimpl \
    vendor/nxp/opensource/monaco/halimpl \
    vendor/nxp/opensource/monaco/interfaces/nfc \
    vendor/qcom/opensource/monaco/commonsys/display \
    vendor/qcom/opensource/monaco/thermal-hal \
    vendor/qcom/opensource/monaco/telephony \
    vendor/qcom/opensource/monaco/thermal-hal \
    vendor/qcom/opensource/monaco/display-core \
    vendor/qcom/opensource/monaco/display-intf \
    vendor/qcom/opensource/monaco/core-utils-vendor \
    vendor/qcom/opensource/monaco/core-utils

ifeq ($(TARGET_USE_WEAR_QC_BT_STACK), true)
    PRODUCT_SOONG_NAMESPACES += \
        vendor/qcom/opensource/monaco/commonsys/packages/apps/Bluetooth \
        vendor/qcom/opensource/monaco/commonsys/system/bt \
        vendor/qcom/opensource/monaco/commonsys/bluetooth_ext
endif #TARGET_USE_WEAR_QC_BT_STACK

ifeq ($(TARGET_USES_NQ_NFC), true)
PRODUCT_SOONG_NAMESPACES += \
    vendor/nxp/opensource/monaco/commonsys/packages/apps/Nfc \
    vendor/nxp/opensource/monaco/commonsys/external/libnfc-nci \
    vendor/nxp/opensource/monaco/commonsys/frameworks
endif

ifeq ($(WEAR_OS_BUILD_SYSTEM_ENABLED), true)
PREBUILT_KERNEL := true
PRODUCT_VENDOR_KERNEL_HEADERS := device/qcom/monaco/kernel-headers
endif

-include $(QC_PROP_ROOT)/common/monaco/copy_files.mk

BUILD_BROKEN_DUP_RULES := true

RELAX_USES_LIBRARY_CHECK := true

########## WEARABLES Specific Flags  #####################

TARGET_SUPPORTS_WEARABLES := true
$(call soong_config_set,secureprocessor_wearable_qti,target_supports_wearable,$(TARGET_SUPPORTS_WEARABLES))
$(call soong_config_set,wifi,target_supports_wearables,$(TARGET_SUPPORTS_WEARABLES))
ifeq ($(filter $(PLATFORM_VERSION),15 VanillaIceCream),$(PLATFORM_VERSION))
$(call soong_config_set,wifi,target_supports_v,true)
endif
# Flag to be used when applicable only for LW
TARGET_SUPPORTS_WEAR_OS := true
# todo: TARGET_SUPPORTS_ANDROID_WEAR to be removed
TARGET_SUPPORTS_ANDROID_WEAR := true
TARGET_SUPPORTS_WEAR_AON := true
AUDIO_FEATURE_ENABLED_SPLIT_A2DP := true
TARGET_SYSTEM_PROP := device/qcom/monaco/system.prop
TARGET_SYSTEM_PROP += device/qcom/monaco/bluetooth.prop
# Target supports smartPA
WEARABLE_SUPPORTS_TFA_SMARTPA := true

TARGET_EXCLUDES_DISPLAY_PP := true
TARGET_EXCLUDES_MULTI_DISPLAY := true

DEVICE_PACKAGE_OVERLAYS += device/qcom/monaco/overlay

INCLUDE_GOOGLE_SANS_FONT := false
CLOCKWORK_ENABLE_HERO_ANGELSWORD_WATCHFACES :=
CLOCKWORK_DISABLE_HANDWRITING := true
CLOCKWORK_INCLUDE_OEM_SETUP :=
CLOCKWORK_ENABLE_DEFAULT_CHARGING_SCREEN := true
CLOCKWORK_USE_GOOGLE_EUICC_LPA := true

# Add Elements watch faces if not disabled
CLOCKWORK_DISABLE_ELEMENTS_WATCHFACES := false
CLOCKWORK_DISABLE_RETAIL_ATTRACT_LOOP := false
CLOCKWORK_ENABLE_SIDEKICK_WATCHFACES := true

# Enable health services flag for 5100
CLOCKWORK_ENABLE_HEALTH_SERVICES_HAL := true

# Setting this flag to 'true' adds all telephony related packages listed
# in 'device/google/clockwork/build/clockwork.mk' to PRODUCT_PACKAGES
CLOCKWORK_ENABLE_TELEPHONY := true

# Use 1P sysui
CLOCKWORK_SYSUI_MODULE := ClockworkSysUiGoogle

# Enable Traditional Watch Mode (TWM)
#CLOCKWORK_ENABLE_TRADITIONAL_WATCH_MODE := true
CLOCKWORK_HOME_PREBUILTS_CUSTOM_DIR := experimental
#For targets which donot support vulkan
TARGET_NOT_SUPPORT_VULKAN := false

# Flag to be used to enable AONUtility hal
TARGET_SUPPORTS_AON_UTILITY := true

# Flag to be used to enable AIDL for AONUtility hal
TARGET_SUPPORTS_AIDL_AON_UTILITY := true

# Flag to be used to enable AONfwLoader hal
TARGET_SUPPORTS_AIDL_AON_FW_LOADER := true

# Flag to be used to enable sidekick metrics feature
TARGET_SUPPORTS_SIDEKICK_METRICS := true

# Flag to enable AIDL DisplayOffload hal
TARGET_SUPPORTS_DISPLAY_OFFLOAD := true
TARGET_SUPPORTS_HIDL_DISPLAY_OFFLOAD := false
TARGET_SUPPORTS_AIDL_DISPLAY_OFFLOAD := true

# Flag to enable OPM Modules
TARGET_SUPPORTS_OPM := false

# Flag to be used to enable WristOrientation hal
TARGET_SUPPORTS_WRIST_ORIENTATION := true
TARGET_SUPPORTS_HIDL_WRIST_UTILITY := false
TARGET_SUPPORTS_AIDL_WRIST_UTILITY := true
# Enable wrist orientation
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    config.enable_wristorientation=1 \
    persist.vendor.touch_offload =0  \
    config.use_aidl_api_for_display_offload=1

# Flag to enable DeepSleep
TARGET_SUPPORTS_DS := false

# Flag to enable Hibernate
TARGET_SUPPORTS_S2D := false

# Flag to enable Hibernation restore from ABL
TARGET_HIBERNATION_INSECURE_ENABLE := true

#Flag to enable arm mode switch in ABL Hibernation restore path
TARGET_HIBERNATION_32BIT_MODE_SWITCH := true

# Enable incremental fs
PRODUCT_PROPERTY_OVERRIDES += \
    ro.incremental.enable=yes

# Support for new wear boot animation
PRODUCT_COPY_FILES += \
     device/google/clockwork/bootanimations/square_360/bootanimation.zip:system/media/bootanimation.zip \
     $(BOARD_COMMON_DIR)/ssohal/metric_sensors_list.txt:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/metric_sensors_list.txt

# Support for device ID attestation
PRODUCT_COPY_FILES += \
     frameworks/native/data/etc/android.software.device_id_attestation.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.device_id_attestation.xml

# Set logcat buffer size to 1Mb for userdebug and eng build
ifneq (,$(filter eng userdebug, $(TARGET_BUILD_VARIANT)))
PRODUCT_PROPERTY_OVERRIDES += \
     ro.logd.size=1048576
endif

PRODUCT_PROPERTY_OVERRIDES += \
  dalvik.vm.dex2oat-threads=2 \
  dalvik.vm.boot-dex2oat-threads=4 \

$(call inherit-product-if-exists, vendor/qcom/gpu/monaco/monaco-gpu-vendor.mk)
############### End Wearables Specfic Flags ################

##############################Go configs###########################################
#Go variant flag
TARGET_HAS_LOW_RAM := true

#target specific runtime prop for qspm
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.qspm.enable=true

# Reduces GC frequency of foreground apps by 50%
PRODUCT_PROPERTY_OVERRIDES += dalvik.vm.foreground-heap-growth-multiplier=2.0
# Disable per_app memcg
PRODUCT_PROPERTY_OVERRIDES += ro.config.per_app_memcg=false

PRODUCT_PACKAGES += \
    android.hardware.sensors-service.multihal \
    android.hardware.sensors@2.0-ScopedWakelock

PRODUCT_PROPERTY_OVERRIDES += persist.vendor.sensors.enable.bypass_worker=true
#Enable WearQSTA
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.sensors.wearqstp=1
#WearQSTA Wakelock by default disabled
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.sensors.wearqstp.lock=0

PRODUCT_SOONG_NAMESPACES += $(QCOM_WLAN_ROOT)/qcwcn/wifi_hal
PRODUCT_SOONG_NAMESPACES += $(QCOM_WLAN_ROOT)/cld80211-lib

# Configstore is disabled for Android Go targets
PRODUCT_PACKAGES += disable_configstore

#########################End of Go configs########################################

# Kernel configurations
TARGET_KERNEL_VERSION := 6.6
$(warning "Build with Kernel platform.")

ifeq ($(TARGET_USES_QSSI), true)
$(call inherit-product, $(BOARD_VCOMMON_DIR)/common.mk)
else
$(call inherit-product, $(BOARD_COMMON_DIR)/common.mk)
endif
# Temporary bring-up config -->
ALLOW_MISSING_DEPENDENCIES := true
# Enable AVB 2.0
BOARD_AVB_ENABLE := true
# Default A/B configuration
ENABLE_AB := true
# Enable virtual-ab by default
ENABLE_VIRTUAL_AB := true

ifeq ($(ENABLE_VIRTUAL_AB), true)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/vabc_features.mk)
PRODUCT_VIRTUAL_AB_COMPRESSION_METHOD := lz4
PRODUCT_VENDOR_PROPERTIES += ro.virtual_ab.compression.threads=true
endif

$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Enable support for APEX updates
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# Enable Dynamic partition
BOARD_DYNAMIC_PARTITION_ENABLE ?= true

# Set API Level for W
SHIPPING_API_LEVEL ?= 36
PRODUCT_SHIPPING_API_LEVEL := $(SHIPPING_API_LEVEL)

# true: earlycon and console enabled
# false: console explicitly disabled
# <empty>: default from kernel
TARGET_CONSOLE_ENABLED ?=

#Suppot to compile recovery without msm headers
TARGET_HAS_GENERIC_KERNEL_HEADERS := true

#Include mainline components
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := false

#Enable product partition Native I/F. It is automatically set to current if
#the shipping API level for the target is greater than 29
PRODUCT_PRODUCT_VNDK_VERSION := current

#Enable product partition Java I/F. It is automatically set to true if
#the shipping API level for the target is greater than 29
PRODUCT_ENFORCE_PRODUCT_PARTITION_INTERFACE := true

ifeq ($(ENABLE_AB), true)
PRODUCT_BUILD_CACHE_IMAGE := false

else
PRODUCT_BUILD_CACHE_IMAGE := true
endif
PRODUCT_BUILD_RAMDISK_IMAGE := true
PRODUCT_BUILD_USERDATA_IMAGE := true

ifeq ($(strip $(BOARD_DYNAMIC_PARTITION_ENABLE)),true)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
# Enable product partition
PRODUCT_BUILD_PRODUCT_IMAGE := true
# Enable System_ext
PRODUCT_BUILD_SYSTEM_EXT_IMAGE := true


PRODUCT_PACKAGES += fastbootd
# Add default implementation of fastboot AIDL.
PRODUCT_PACKAGES += android.hardware.fastboot-service.example_recovery

# enable vbmeta_system
BOARD_AVB_VBMETA_SYSTEM := system product system_ext
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2
#$(call inherit-product, build/make/target/product/gsi_keys.mk)
endif

ifeq ($(TARGET_USES_KERNEL_PLATFORM),true)
ifneq ("$(wildcard device/qcom/$(TARGET_BOARD_PLATFORM)-kernel/vendor_dlkm/system_dlkm.modules.blocklist)", "")
PRODUCT_COPY_FILES += device/qcom/$(TARGET_BOARD_PLATFORM)-kernel/vendor_dlkm/system_dlkm.modules.blocklist:$(TARGET_COPY_OUT_VENDOR_DLKM)/lib/modules/system_dlkm.modules.blocklist
endif
endif

# Enable fsck.f2fs tool
PRODUCT_PACKAGES += fsck.f2fs

# f2fs utilities
PRODUCT_PACKAGES += \
 sg_write_buffer \
 f2fs_io \
 check_f2fs

# Userdata checkpoint
PRODUCT_PACKAGES += \
 checkpoint_gc

LOCAL_PATH := device/qcom/monaco
ifeq ($(ENABLE_AB), true)
# Userdata checkpoint start
AB_OTA_POSTINSTALL_CONFIG += \
RUN_POSTINSTALL_vendor=true \
POSTINSTALL_PATH_vendor=bin/checkpoint_gc \
FILESYSTEM_TYPE_vendor=ext4 \
POSTINSTALL_OPTIONAL_vendor=true
# Userdata checkpoint end
PRODUCT_COPY_FILES += $(LOCAL_PATH)/fstabs/fstab_AB_dynamic_partition.qti:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom
PRODUCT_COPY_FILES += $(LOCAL_PATH)/fstabs/fstab_non_AB_dynamic_partition.qti:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom
endif

#fstab.qcom
PRODUCT_PACKAGES += fstab.qcom

BOARD_HAVE_BLUETOOTH := false
BOARD_HAVE_QCOM_FM := false
TARGET_DISABLE_PERF_OPTIMIATIONS := false

TARGET_ENABLE_QC_AV_ENHANCEMENTS := true

TARGET_DEFINES_DALVIK_HEAP := true

# Temporary bring-up config <--
###########
PRODUCT_PROPERTY_OVERRIDES  += \
     dalvik.vm.heapstartsize=8m \
     dalvik.vm.heapsize=128m \
     dalvik.vm.heaptargetutilization=0.75 \
     dalvik.vm.heapminfree=6m \
     dalvik.vm.heapmaxfree=8m

# Setting this flag to 'true' adds all telephony related packages listed
# in 'device/google/clockwork/build/clockwork.mk' to PRODUCT_PACKAGES
CLOCKWORK_ENABLE_TELEPHONY := true

# Enable Android Pay.
CLOCKWORK_ENABLE_TAPANDPAY := true
CLOCKWORK_ENABLE_GOOGLEPARTNERSETUP := true

# Enable Clockwork Display offload service
CLOCKWORK_ENABLE_DISPLAY_OFFLOAD := true

TARGET_USES_AOSP := true
TARGET_USES_AOSP_FOR_AUDIO := true
TARGET_USES_QCOM_BSP := false
ifeq ($(TARGET_USES_AOSP),true)
TARGET_DISABLE_DASH := true
endif

TARGET_ENABLE_QSEECOM := true
TARGET_ENABLE_DSQB    := true
TARGET_ENABLE_SECUREMSM_QSEECOM_FIRST_STAGE := true

TARGET_USES_QMAA_OVERRIDE_RPMB := true
TARGET_USES_QMAA_OVERRIDE_GPT  := true
TARGET_USES_QMAA_OVERRIDE_GP := true

# Enable bazel build support for kernel techpack
TARGET_KERNEL_SUPPORTS_BAZEL := true

# Flag to be used to enable dump state support
PRODUCT_ENABLE_WAER_DUMPSTATE_SUPPORT := true

#Flag to handle for Audio Bring up
AUDIO_USE_STUB_HAL := false

# Audio configuration file

#Enable AHAL and AGM as single process
TARGET_USES_AGM_HIDL := true

ifneq ($(BOARD_OPENSOURCE_DIR), )
   -include $(TOPDIR)$(BOARD_OPENSOURCE_DIR)/audio-hal/primary-hal/configs/monaco/monaco.mk
else
   -include $(TOPDIR)vendor/qcom/opensource/audio-hal/primary-hal/configs/monaco/monaco.mk
endif # BOARD_OPENSOURCE_DIR


$(call inherit-product, device/google/clockwork/build/clockwork.mk)
# List available watch ringtones in Settings->Sound->Watch ringtone option
$(call inherit-product, device/google/clockwork/build/clockwork_ringtones.mk)
# Add all supported software sudio codecs to PRODUCT_PACKAGES
$(call inherit-product, device/google/clockwork/build/clockwork_audio.mk)
# include clockwork-services, if present (for full-source PDK builds)
$(call inherit-product-if-exists,vendor/google_clockwork/products/clockwork_services.mk)

# Target naming
PRODUCT_NAME := monaco
PRODUCT_DEVICE := monaco
PRODUCT_BRAND := google
PRODUCT_MODEL := Dialga



#Binder size property
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.mediacodec.binder.size=256

TARGET_DISABLE_DISPLAY := false

#Disable episteme package
TARGET_SUPPORTS_EPISTEME := false

#Enable llvm support for kernel
KERNEL_LLVM_SUPPORT := true

TARGET_EXCLUDES_DISPLAY_PP := true

TARGET_ENABLE_QC_AV_ENHANCEMENTS := true

# media_profiles and media_codecs xmls for monaco
ifeq ($(TARGET_ENABLE_QC_AV_ENHANCEMENTS), true)
PRODUCT_COPY_FILES += $(BOARD_COMMON_DIR)/media/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_vendor.xml
endif

###########
#Default vendor image configuration
ENABLE_VENDOR_IMAGE := true

# default is nosdcard, S/W button enabled in resource
PRODUCT_CHARACTERISTICS := nosdcard,watch

BOARD_FRP_PARTITION_NAME := frp

# Android EGL implementation
PRODUCT_PACKAGES += libGLES_android

PRODUCT_PACKAGES += fs_config_files
PRODUCT_PACKAGES += qpnp_pon.kl
PRODUCT_PACKAGES += gpio-keys.kl
PRODUCT_PACKAGES += libvolumelistener

ifeq ($(ENABLE_AB), true)

$(call soong_config_set,bootctrl,target_supports_wearable,$(TARGET_SUPPORTS_WEARABLES))

# A/B related packages
PRODUCT_PACKAGES += update_engine \
    update_engine_client \
    update_verifier \
    android.hardware.boot-service.qti \
    android.hardware.boot-service.qti.recovery

PRODUCT_HOST_PACKAGES += \
    brillo_update_payload
# Boot control HAL test app
PRODUCT_PACKAGES_DEBUG += bootctl

PRODUCT_PACKAGES += \
  update_engine_sideload

endif
DEVICE_FRAMEWORK_MANIFEST_FILE := device/qcom/monaco/framework_manifest.xml


PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
      ro.bt.bdaddr_path=/mnt/vendor/persist/bdaddr.txt

PRODUCT_PROPERTY_OVERRIDES += \
persist.vendor.qcom.bluetooth.soc=slate

# Enable A2DP offload
PRODUCT_PROPERTY_OVERRIDES += \
ro.bluetooth.a2dp_offload.supported=true

# Add offload codecs
PRODUCT_PROPERTY_OVERRIDES += \
    persist.bluetooth.a2dp_offload.cap=sbc-aac

PRODUCT_PROPERTY_OVERRIDES += \
    bluetooth.a2dp.source.aptx_priority.config=-1 \
    bluetooth.a2dp.source.aptx_hd_priority.config=-1 \
    bluetooth.a2dp.source.ldac_priority.config=-1

# Vendor property for enable A2DP offload
PRODUCT_PROPERTY_OVERRIDES += \
persist.bluetooth.a2dp_offload.disabled =false

DEVICE_MANIFEST_SKUS := monaco
DEVICE_MANIFEST_MONACO_FILES := device/qcom/monaco/manifest_monaco.xml

ifneq ($(BOARD_OPENSOURCE_DIR), )
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := \
    $(BOARD_COMMON_DIR)/vendor_framework_compatibility_matrix.xml \
    $(BOARD_OPENSOURCE_DIR)/core-utils/vendor_framework_compatibility_matrix.xml
else
    DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := \
    $(BOARD_COMMON_DIR)/vendor_framework_compatibility_matrix.xml \
    vendor/qcom/opensource/core-utils/vendor_framework_compatibility_matrix.xml
endif # BOARD_OPENSOURCE_DIR

#DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    device/qcom/monaco/vendor_framework_compatibility_matrix.xml

DEVICE_MATRIX_FILE   := $(BOARD_COMMON_DIR)/compatibility_matrix.xml

# Kernel modules install path
KERNEL_MODULES_INSTALL := dlkm
KERNEL_MODULES_OUT := out/target/product/$(PRODUCT_NAME)/$(KERNEL_MODULES_INSTALL)/lib/modules

# Wearcore feature
PRODUCT_COPY_FILES += \
        frameworks/native/data/etc/wearable_core_hardware.xml:system/etc/permissions/wearable_core_hardware.xml \
        frameworks/native/data/etc/android.hardware.audio.output.xml:system/etc/permissions/android.hardware.audio.output.xml \
        frameworks/av/media/libstagefright/data/media_codecs_google_video_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_video_le.xml \
        frameworks/native/data/etc/android.hardware.screen.portrait.xml:system/etc/permissions/android.hardware.screen.portrait.xml \
        frameworks/native/data/etc/android.hardware.sensor.barometer.xml:system/etc/permissions/android.hardware.sensor.barometer.xml

# VB xml
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.verified_boot.xml:system/etc/permissions/android.software.verified_boot.xml

#$(call inherit-product, device/google/clockwork/build/wearable-mdpi-512-dalvik-heap.mk)

#Enable full treble flag
PRODUCT_FULL_TREBLE_OVERRIDE := true
PRODUCT_VENDOR_MOVE_ENABLED := true
PRODUCT_COMPATIBLE_PROPERTY_OVERRIDE := true
TARGET_SUPPORT_SOTER := true
TARGET_MOUNT_POINTS_SYMLINKS := false

#set KMGK_USE_QTI_SERVICE to true to enable QTI KEYMASTER and GATEKEEPER HIDLs
ifeq ($(ENABLE_VENDOR_IMAGE), true)
KMGK_USE_QTI_SERVICE := true
endif

#RKP
PRODUCT_PRODUCT_PROPERTIES += \
    remote_provisioning.enable_rkpd=true \
    remote_provisioning.strongbox.rkp_only=true \
    remote_provisioning.hostname=remoteprovisioning.googleapis.com

BOARD_VNDK_VERSION := current
TARGET_MOUNT_POINTS_SYMLINKS := false

PRODUCT_PACKAGES += telephony-ext

# Enable telephpony ims feature
PRODUCT_COPY_FILES += \
     frameworks/native/data/etc/android.hardware.telephony.ims.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.ims.xml


#Charger
PRODUCT_PACKAGES += qbg_coproc_fstab.qti

# Vendor property to enable advanced network scanning
PRODUCT_PROPERTY_OVERRIDES += \
    persist.vendor.radio.enableadvancedscan=true

# Property to disable ZSL mode
PRODUCT_PROPERTY_OVERRIDES += \
    camera.disable_zsl_mode=1

#SKU Property to run device manifest
PRODUCT_PROPERTY_OVERRIDES += \
    ro.boot.product.vendor.sku=monaco

# Enable qcrild and disable rild
ENABLE_VENDOR_RIL_SERVICE := true
PRODUCT_PROPERTY_OVERRIDES += \
ro.crypto.volume.filenames_mode = "aes-256-cts" \
ro.crypto.allow_encrypt_override = true

dex2oat_blacklist := ClockworkPlayAutoInstallConfig \
                     ClockworkBugReportSender \
                     PrebuiltBugleWearable \
                     PrebuiltDeskClockMicroApp \
                     TalkbackWearPrebuilt \
                     TranslatePrebuiltWearable \
                     VZMessages
$(call add-product-dex-preopt-module-config,$(dex2oat_blacklist),disable)

PRODUCT_PACKAGES += slate-spi.idc
PRODUCT_COPY_FILES += \
		 device/qcom/monaco/slate-spi.idc:system/usr/idc/slate-spi.idc

# diag-router
TARGET_HAS_DIAG_ROUTER := true

#----------------------------------------------------------------------
# wlan specific
#----------------------------------------------------------------------
ifneq ($(BOARD_WLAN_DIR), )
   include $(BOARD_WLAN_DIR)/monaco/wlan.mk
else
   include device/qcom/wlan/monaco/wlan.mk
endif # BOARD_WLAN_DIR

PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

# For QSSI builds, we should skip building the system image. Instead we build the
# "non-system" images (that we support).
ifeq ($(TARGET_USES_QSSI), true)
    PRODUCT_BUILD_SYSTEM_IMAGE := false
    PRODUCT_BUILD_SYSTEM_OTHER_IMAGE := false
    PRODUCT_BUILD_VENDOR_IMAGE := true
    PRODUCT_BUILD_VENDOR_DLKM_IMAGE := true
    PRODUCT_BUILD_PRODUCT_IMAGE := false
    PRODUCT_BUILD_SYSTEM_EXT_IMAGE := false
    PRODUCT_BUILD_ODM_IMAGE := false
    ifeq ($(ENABLE_AB), true)
        PRODUCT_BUILD_CACHE_IMAGE := false
    else
        PRODUCT_BUILD_CACHE_IMAGE := true
    endif
    PRODUCT_BUILD_RAMDISK_IMAGE := true
    PRODUCT_BUILD_RECOVERY_IMAGE := true
    PRODUCT_BUILD_USERDATA_IMAGE := true

    # Also, since we're going to skip building the system image, we also skip
    # building the OTA package. We'll build this at a later step.
    TARGET_SKIP_OTA_PACKAGE := true
endif

TARGET_USES_NEW_ION := true

# Disable DLKM generation until build support is available
TARGET_KERNEL_DLKM_DISABLE := true

# Tech specific flags
TARGET_KERNEL_DLKM_AUDIO_OVERRIDE := true
TARGET_KERNEL_DLKM_BT_OVERRIDE := true
TARGET_KERNEL_DLKM_CAMERA_OVERRIDE := false
TARGET_KERNEL_DLKM_NFC_OVERRIDE := true
TARGET_KERNEL_DLKM_DISPLAY_OVERRIDE := true
TARGET_KERNEL_DLKM_MM_DRV_OVERRIDE := false
TARGET_KERNEL_DLKM_SECURE_MSM_OVERRIDE := true
TARGET_KERNEL_DLKM_SECUREMSM_QTEE_OVERRIDE := true
TARGET_KERNEL_DLKM_DATA_OVERRIDE := false
TARGET_KERNEL_DLKM_DATAIPA_OVERRIDE := true
TARGET_KERNEL_DLKM_DATARMNET_OVERRIDE := true
TARGET_KERNEL_DLKM_DATARMNETEXT_OVERRIDE := true
TARGET_KERNEL_DLKM_THERMAL_OVERRIDE := false
TARGET_KERNEL_DLKM_TOUCH_OVERRIDE := true
TARGET_KERNEL_DLKM_VIDEO_OVERRIDE := true
TARGET_KERNEL_DLKM_WLAN_OVERRIDE := true
TARGET_KERNEL_DLKM_MMRM_OVERRIDE := false
TARGET_KERNEL_DLKM_FASTRPC_OVERRIDE := true
 # Temp changes
TARGET_SUPPORTS_SIDEKICK_METRICS := false
TARGET_SUPPORTS_S2D := false

###################################################################################
# This is the End of target.mk file.
# Now, Pickup other split product.mk files:
###################################################################################
ifeq ($(WEAR_OS_BUILD_SYSTEM_ENABLED), true)
$(call inherit-product-if-exists, $(QC_PROP_ROOT)/wear/common/vendor_products.mk)
else
ifeq ($(TARGET_USES_QSSI), true)
$(foreach sdefs, $(sort $(wildcard vendor/qcom/defs/product-defs/system/*.mk)), \
    $(call inherit-product, $(sdefs)))
$(foreach vdefs, $(sort $(wildcard vendor/qcom/defs/product-defs/vendor/*.mk)), \
    $(call inherit-product, $(vdefs)))
else
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/vendor/*.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/system/*.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/*.mk)

#include adsprpc makefiles
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/adsprpc_vendor_product.mk)


#############include BT make files#################################################
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/bt-system-opensource-product.mk)
ifeq ($(TARGET_USE_WEAR_QC_BT_STACK),true)
$(call inherit-product-if-exists, vendor/qcom/defs/board-defs/legacy/bt-commonsys-intf-legacy-board.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/bt-system-proprietary-product.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/bt-vendor-proprietary-product.mk)
endif
###################################################################################


# include gps makefiles
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/gps-product.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/gps-system-product.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/gps-product-hal.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/gps-product-opensource.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/board-defs/legacy/gps-board.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/board-defs/legacy/gps-system-board.mk)

#include power makefiles
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/power-vendor-product.mk)
$(call inherit-product-if-exists, vendor/qcom/defs/board-defs/legacy/power-vendor-board.mk)

#Enable vibrator packages
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/vibrator_product.mk)

#Enable perf products if exiss
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/legacy/perf-product-*.mk)
endif
###################################################################################
endif

#Set power and stem_primary buttons locations
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.power.location.x = 340 \
    ro.power.location.y = 70 \
    ro.stem_primary.location.x = 340 \
    ro.stem_primary.location.y = 340

# Use Wear4 Engineering Companion
PRODUCT_PROPERTY_OVERRIDES += \
    ro.oem.companion_package = "com.google.android.apps.wear.engcompanion" \
    ro.oem.companion_digest = "190ca1fbead519a15c58487e6b12e37be6e6fb4a"

#use the System Weather Provider
CLOCKWORK_ENABLE_DWF_WEATHER_PROVIDER := true

RIL_USE_ADB_PROP_FOR_APM_SIM_NOT_PWDN := true

# For quickboot after Deepsleep
PRODUCT_PACKAGES += monaco_quickboot.rc

# Enable and add libhalvendorextension properties
PRODUCT_PACKAGES += android.hardware.audio.parameter_parser.example_service \

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.audio.ihaladaptervendorextension_enabled=true \
    ro.audio.ihaladaptervendorextension_libname="libaudiohalvendorextn.so"

