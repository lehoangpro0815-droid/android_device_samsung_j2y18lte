#
# Copyright (C) 2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/j2y18lte

# Inherit from common mithorium-common
# Vendor image is built from source; do not use prebuilt vendor sepolicy.
TARGET_USES_PREBUILT_VENDOR_SEPOLICY := false

include device/xiaomi/mithorium-common/BoardConfigCommon.mk


# Asserts
TARGET_OTA_ASSERT_DEVICE := j2y18lte,j2y18ltekx,SM-J250F,SM-J250G

# Camera
MI8937_CAM_USE_RENAMED_BLOBS_L := true
MI8937_CAM_USE_RENAMED_BLOBS_U := true

# Display
TARGET_SCREEN_DENSITY := 240

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Init
TARGET_INIT_VENDOR_LIB := //$(DEVICE_PATH):init_xiaomi_mi8937
TARGET_RECOVERY_DEVICE_MODULES := init_xiaomi_mi8937

# Kernel
BOARD_KERNEL_CMDLINE += androidboot.android_dt_dir=/non-existent androidboot.boot_devices=soc/7824900.sdhci
TARGET_KERNEL_VERSION := 3.18
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_CONFIG := j2y18lte_defconfig
TARGET_KERNEL_SOURCE := kernel/samsung/msm8917

# Partitions (Galaxy J2 Pro: legacy separate partitions, no dynamic super)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_PARTITION_SIZE := 106954752
BOARD_USERDATAIMAGE_PARTITION_SIZE := 10568597504

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3514826752
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_PARTITION_SIZE := 536870912
TARGET_COPY_OUT_VENDOR := vendor

# Power
TARGET_TAP_TO_WAKE_NODE := "/proc/sys/dev/dt2w"

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.qcom

# Security patch level
VENDOR_SECURITY_PATCH := 2019-04-01

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Inherit from the proprietary version
include vendor/xiaomi/Mi8917/BoardConfigVendor.mk
