#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

COMMON_PATH := device/samsung/sm8350-common

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 := 
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a75

# Audio (AudioReach: arpal-lx + graphservices + audio-ar, AIDL)
AUDIO_FEATURE_ENABLED_AHAL_EXT := false
AUDIO_FEATURE_ENABLED_DLKM := true
AUDIO_FEATURE_ENABLED_DS2_DOLBY_DAP := false
AUDIO_FEATURE_ENABLED_DTS_EAGLE := false
AUDIO_FEATURE_ENABLED_DYNAMIC_LOG := false
AUDIO_FEATURE_ENABLED_EC_REF_CAPTURE := true
AUDIO_FEATURE_ENABLED_EXT_AMPLIFIER := false
AUDIO_FEATURE_ENABLED_EXTENDED_COMPRESS_FORMAT := true
AUDIO_FEATURE_ENABLED_GEF_SUPPORT := true
AUDIO_FEATURE_ENABLED_GKI := true
AUDIO_FEATURE_ENABLED_HW_ACCELERATED_EFFECTS := false
AUDIO_FEATURE_ENABLED_INSTANCE_ID := true
AUDIO_FEATURE_ENABLED_PROXY_DEVICE := true
AUDIO_FEATURE_ENABLED_SSR := false
AUDIO_FEATURE_ENABLED_SVA_MULTI_STAGE := true
AUDIOSERVER_MULTILIB := 32
# st-hal-ar (AIDL soundtrigger3) is wired up manually below; the legacy
# BOARD_SUPPORTS_OPENSOURCE_STHAL path would pull in the removed st-hal namespace.
BOARD_SUPPORTS_OPENSOURCE_STHAL := false
BOARD_SUPPORTS_SOUND_TRIGGER := true
BOARD_USES_ALSA_AUDIO := true
TARGET_USES_QCOM_AUDIO_AR := true
TARGET_USES_QCOM_MM_AUDIO := true

# ART
WITH_DEXPREOPT := true
DEX_PREOPT_DEFAULT := generate-vdex-and-image
WITH_DEXPREOPT_DEBUG_INFO := false

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := lahaina
TARGET_NO_BOOTLOADER := true

# Camera
SOONG_CONFIG_NAMESPACES += samsungCameraVars
SOONG_CONFIG_samsungCameraVars += \
    extra_ids \
    needs_fps_field \
    needs_sec_get_cam_pos_v1 \
    needs_sec_get_cam_pos_v2 \
    needs_sec_qcom_reserved_field \
    needs_sec_reserved_field \
    needs_sec_torch_strength_before_init \
    usage_64bit

# ID=54 is macro
SOONG_CONFIG_samsungCameraVars_extra_ids := 54
SOONG_CONFIG_samsungCameraVars_needs_fps_field := false
SOONG_CONFIG_samsungCameraVars_needs_sec_get_cam_pos_v1 := false
SOONG_CONFIG_samsungCameraVars_needs_sec_get_cam_pos_v2 := false
SOONG_CONFIG_samsungCameraVars_needs_sec_qcom_reserved_field := false
SOONG_CONFIG_samsungCameraVars_needs_sec_reserved_field := true
SOONG_CONFIG_samsungCameraVars_needs_sec_torch_strength_before_init := true
SOONG_CONFIG_samsungCameraVars_usage_64bit := false

# Types for the select() based camera configurables
SOONG_CONFIG_TYPE_samsungCameraVars_needs_fps_field := bool
SOONG_CONFIG_TYPE_samsungCameraVars_needs_sec_get_cam_pos_v1 := bool
SOONG_CONFIG_TYPE_samsungCameraVars_needs_sec_get_cam_pos_v2 := bool
SOONG_CONFIG_TYPE_samsungCameraVars_needs_sec_qcom_reserved_field := bool
SOONG_CONFIG_TYPE_samsungCameraVars_needs_sec_reserved_field := bool
SOONG_CONFIG_TYPE_samsungCameraVars_needs_sec_torch_strength_before_init := bool
SOONG_CONFIG_TYPE_samsungCameraVars_usage_64bit := bool

# Dexpreopt
BOARD_USES_SYSTEM_OTHER_ODEX := true

# Display (Lahaina-6-12 CLO display HAL: composer v3_4, gralloc4/5, DRM PP)
TARGET_GRALLOC_HANDLE_HAS_CUSTOM_CONTENT_MD_RESERVED_SIZE := true
TARGET_GRALLOC_HANDLE_HAS_RESERVED_SIZE := true
TARGET_USES_GRALLOC4 := true
TARGET_USES_GRALLOC5 := true
TARGET_USES_DRM_PP := true
TARGET_FORCE_HWC_FOR_VIRTUAL_DISPLAYS := true
MAX_VIRTUAL_DISPLAY_DIMENSION := 4096
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
TARGET_USES_QCOM_DISPLAY_BSP := true
TARGET_USES_COLOR_METADATA := true
TARGET_HAS_WIDE_COLOR_DISPLAY := true
TARGET_HAS_HDR_DISPLAY := true
TARGET_USES_DISPLAY_RENDER_INTENTS := true
TARGET_USE_COLOR_MANAGEMENT := true
SF_WCG_COMPOSITION_DATA_SPACE := 143261696
TARGET_USES_QTI_MAPPER_2_0 := true
TARGET_USES_QTI_MAPPER_EXTENSIONS_1_1 := true
# lahaina is in UM_5_4_FAMILY, so BoardConfigQcom.mk would default to v3_3;
# the 6.12 display HAL composer is built against composer3-V4.
SOONG_CONFIG_qtidisplay_composer_version := v3_4

# Fingerprint
TARGET_SEC_FP_REQUEST_FORCE_CALIBRATE := true

# Filesystem
TARGET_FS_CONFIG_GEN := $(COMMON_PATH)/config.fs

# HIDL
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := \
    $(COMMON_PATH)/vintf/framework_compatibility_matrix.xml \
    hardware/qcom-caf/common/vendor_framework_compatibility_matrix.xml \
    hardware/qcom-caf/common/vendor_framework_compatibility_matrix_legacy.xml \
    hardware/samsung/vintf/samsung_framework_compatibility_matrix.xml

DEVICE_MATRIX_FILE := \
    hardware/qcom-caf/common/compatibility_matrix.xml

# Kernel
BOARD_BOOT_HEADER_VERSION := 3
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_CMDLINE := \
    androidboot.hardware=qcom androidboot.memcg=1 \
    androidboot.selinux=permissive \
    androidboot.usbcontroller=a600000.dwc3 swiotlb=2048 \
    cgroup.memory=nokmem,nosocket \
    cpuinfo.chipname=SM8350 \
    console=null \
    firmware_class.path=/vendor/firmware_mnt/image \
    init_debug=1 \
    loop.max_part=7 \
    lpm_levels.sleep_disabled=1 \
    msm_rtb.filter=0x237 \
    panic=4 \
    pcie_ports=compat \
    printk.devkmsg=on \
    service_locator.enable=1

BOARD_KERNEL_IMAGE_NAME := Image
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_SEPARATED_DTBO := true
BOARD_MKBOOTIMG_ARGS :=  --header_version $(BOARD_BOOT_HEADER_VERSION)
TARGET_KERNEL_SOURCE := kernel/samsung/sm8350
TARGET_KERNEL_EXT_MODULE_ROOT := kernel/samsung/sm8350-modules
TARGET_KERNEL_EXT_MODULES := .

# Metadata
BOARD_USES_METADATA_PARTITION := true

# Partitions, obtained with blockdev --getsize64
-include vendor/lineage/config/BoardConfigReservedSize.mk

BOARD_BOOTIMAGE_PARTITION_SIZE        := 100663296
BOARD_CACHEIMAGE_PARTITION_SIZE       := 629145600
BOARD_DTBOIMG_PARTITION_SIZE          := 25165824
BOARD_RECOVERYIMAGE_PARTITION_SIZE    := 81788928
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296

# Super Partitions, obtained with ls -l /dev/block/mapper, blockdev --getsize64 /dev/blockdev/dm-*
BOARD_SUPER_PARTITION_GROUPS                    := samsung_dynamic_partitions
BOARD_SUPER_PARTITION_SIZE                      := 9126805504
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE           := 9122611200 
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    odm \
    product \
    system \
    system_ext \
    vendor

BOARD_FLASH_BLOCK_SIZE := 262144 # (BOARD_KERNEL_PAGESIZE * 64)

BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE      := ext4
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE        := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE    := ext4
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE     := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE   := f2fs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE     := ext4

# Out dirs
TARGET_COPY_OUT_ODM := odm
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_VENDOR := vendor

# HIDL
DEVICE_MANIFEST_FILE := \
    $(COMMON_PATH)/vintf/manifest_lahaina.xml

# Platform
PRODUCT_PLATFORM := lahaina 
TARGET_BOARD_PLATFORM := lahaina

# Properties
TARGET_ODM_PROP += $(COMMON_PATH)/odm.prop
TARGET_PRODUCT_PROP += $(COMMON_PATH)/product.prop
TARGET_SYSTEM_EXT_PROP += $(COMMON_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(COMMON_PATH)/vendor.prop

# QCOM
BOARD_USES_QCOM_HARDWARE := true
QCOM_SOONG_NAMESPACE := hardware/qcom-caf/sm8350-6.12

# Lahaina-6-12 HAL namespaces. lahaina is in UM_6_12_FAMILY (qcom_defs.mk), so
# BoardConfigQcom.mk selects the device-specific display namespace natively;
# the legacy-um data-ipa path still needs opting out (lahaina stays in UM_5_4).
USE_DEVICE_SPECIFIC_DATA_IPA_CFG_MGR := true
PRODUCT_SOONG_NAMESPACES += \
    hardware/qcom-caf/sm8350-6.12/data-ipa-cfg-mgr \
    vendor/qcom/opensource/audio-hal/st-hal-ar

# st-hal-ar resolves libarpal_headers/libar-pal through these namespaces
$(call soong_config_set,qtiaudio,headers_namespace,hardware/qcom-caf/sm8350-6.12)
$(call soong_config_set,qtiaudio,libarpal_namespace,hardware/qcom-caf/sm8350-6.12)

# Recovery
BOARD_HAS_DOWNLOAD_MODE := true
BOARD_INCLUDE_RECOVERY_DTBO := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_RECOVERY_MKBOOTIMG_ARGS += --header_version 2
TARGET_NO_RECOVERY := false
TARGET_RECOVERY_FSTAB := $(COMMON_PATH)/recovery/root/fstab.qcom
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
TARGET_USERIMAGES_SPARSE_F2FS_DISABLED := false
TARGET_USERIMAGES_USE_F2FS := true
TARGET_USES_MKE2FS := true

# Releasetools
TARGET_RELEASETOOLS_EXTENSIONS := $(COMMON_PATH)/releasetools

# RIL
ENABLE_VENDOR_RIL_SERVICE := true

# Security
VENDOR_SECURITY_PATCH := 2025-04-01

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3

# Enable chain partition for recovery.
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Enable chain partition for system.
BOARD_AVB_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_SYSTEM_ROLLBACK_INDEX_LOCATION := 1

# SEPolicy
include device/qcom/sepolicy_vndr/SEPolicy.mk

BOARD_ROOT_EXTRA_FOLDERS := \
    carrier \
    dqmdbg \
    efs \
    keydata \
    keyrefuge \
    metadata \
    omr \
    optics \
    prism \
    spu

BOARD_VENDOR_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/vendor
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/public

# IMS (ImsStack/ImsMedia) - see ims/ims.mk
ifneq ($(wildcard packages/modules/ImsMedia/sepolicy/system_ext/private/imsmedia.te),)
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    packages/modules/ImsMedia/sepolicy/system_ext/private \
    $(COMMON_PATH)/ims/sepolicy/system_ext/private
endif

# Treble
BOARD_VNDK_VERSION := current

# Get non-open-source specific aspects
include vendor/samsung/sm8350-common/BoardConfigVendor.mk
