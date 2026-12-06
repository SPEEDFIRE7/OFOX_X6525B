#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
# Fixed by OrangeFox build - corrected package list from working TWRP ramdisk
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X6525B

# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.0-impl \
    android.hardware.boot@1.0-service \
    android.hardware.boot@1.1-impl \
    android.hardware.boot@1.1-service \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-service

PRODUCT_PACKAGES += \
    bootctrl.mt6765

# Recovery packages (verified from working ramdisk)
PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload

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

# Update engine for A/B
PRODUCT_PACKAGES += \
    update_engine_sideload \
    update_verifier
