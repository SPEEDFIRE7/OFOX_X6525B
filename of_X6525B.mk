#
# OrangeFox Recovery Project
# Copyright (C) 2026 The OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common OrangeFox stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from X6525B device
$(call inherit-product, device/infinix/X6525B/device.mk)

# Device identifier
PRODUCT_DEVICE := X6525B
PRODUCT_NAME := of_X6525B
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix Smart 8 Pro
PRODUCT_MANUFACTURER := Infinix

PRODUCT_GMS_CLIENTID_BASE := android-infinix

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="of_X6525B-eng 16.1.0 SP2A.220405.004 eng.runner test-keys"

BUILD_FINGERPRINT := Infinix/of_X6525B/X6525B:16.1.0/SP2A.220405.004:eng/test-keys

# OrangeFox specific properties
OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_STATUS_H := 95
OF_SCREEN_H := 2400
OF_CLOCK_POS := 1
OF_HIDE_NOTCH := 1
OF_ALLOW_DISABLE_NAVBAR := 0
OF_USE_GREEN_LED := 0
OF_FBE_METADATA_MOUNT_IGNORE := 1
OF_DONT_PATCH_ENCRYPTED_DEVICE := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_NO_MIUI_PATCH_WARNING := 1
OF_QUICK_BACKUP_LIST := /boot;/dtbo;/data;/system_image;/vendor_image;
OF_USE_TWRP_SAR_DETECT := 1
OF_SUPPORT_ALL_BLOCK_OTA := 1
OF_FIX_OTA_UPDATE_MANUAL_FLASH_ERROR := 1
OF_DISABLE_MIUI_OTA_BY_DEFAULT := 1
OF_USE_LEGACY_BATTERY_SERVICES := 1
