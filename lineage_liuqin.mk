#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from liuqin device
$(call inherit-product, device/xiaomi/liuqin/device.mk)

# Inherit from common lineage configuration
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

PRODUCT_NAME := lineage_liuqin
PRODUCT_DEVICE := liuqin
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 23046RP50C

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="liuqin-user 15 AQ3A.250604.001 OS2.0.213.0.VMYCNXM release-keys" \
    BuildFingerprint=Xiaomi/liuqin/liuqin:15/AQ3A.250604.001/OS2.0.213.0.VMYCNXM:user/release-keys \
    DeviceProduct=liuqin \
    SystemName=liuqin

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# AxionOS stuff
TARGET_DISABLE_EPPE := true
TARGET_ENABLE_BLUR := true
TARGET_INCLUDES_LOS_PREBUILTS := true
