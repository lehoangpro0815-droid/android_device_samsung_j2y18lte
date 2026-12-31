#
# Copyright (C) 2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_n_mr1.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from j2y18lte device
PRODUCT_HARDWARE := j2y18lte
$(call inherit-product, device/samsung/j2y18lte/device.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_PACKAGES += \
    xiaomi_riva_overlay_lineage \
    xiaomi_rolex_overlay_lineage \
    xiaomi_ulysse_overlay_lineage

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := j2y18lte
PRODUCT_NAME := lineage_j2y18lte
BOARD_VENDOR := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := Galaxy J2 Pro
PRODUCT_MANUFACTURER := samsung
TARGET_VENDOR := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="j2y18ltekx-user 7.1.1 NMF26X.J250NKOU1ARL1 release-keys"

BUILD_FINGERPRINT := "samsung/j2y18ltekx/j2y18ltekx:7.1.1/NMF26X/J250NKOU1ARL1:user/release-keys"
