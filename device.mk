#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
# Fixed by OrangeFox build - corrected package list from working TWRP ramdisk
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X6525B

# TEE / Keymaster (required for decryption)
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.1-service.trustonic \
    vendor.mediatek.hardware.keymaster_attestation@1.1-service \
    android.hardware.gatekeeper@1.0-service \
    vendor.trustonic.tee@1.0 \
    vendor.trustonic.tee@1.1 \
    mcDriverDaemon \
    mtk_plpath_utils

# Health HAL
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-service \
    android.hardware.health@2.0-service

# Vibrator
PRODUCT_PACKAGES += \
    vendor.mediatek.hardware.vibrator@1.0-service

