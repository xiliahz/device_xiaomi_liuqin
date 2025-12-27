#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LIUQIN_PREBUILT := device/xiaomi/liuqin-prebuilt

# Kill lineage kernel build task while preserving kernel
TARGET_KERNEL_HEADERS_SKIP := true

TARGET_NO_KERNEL_OVERRIDE := true
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(LIUQIN_PREBUILT)/kernel/Image
TARGET_PREBUILT_DTB := $(LIUQIN_PREBUILT)/kernel/dtb.img
PRODUCT_COPY_FILES += \
    $(LIUQIN_PREBUILT)/kernel/dtb.img:$(TARGET_COPY_OUT)/dtb.img
    
BOARD_PREBUILT_DTBOIMAGE := $(LIUQIN_PREBUILT)/kernel/dtbo.img
BOARD_PREBUILT_ODMIMAGE := $(LIUQIN_PREBUILT)/odm.img
BOARD_PREBUILT_VENDORIMAGE := $(LIUQIN_PREBUILT)/vendor.img

# Kernel modules
BOOT_KERNEL_MODULES := $(strip $(shell cat $(LIUQIN_PREBUILT)/vendor_ramdisk/modules.load.recovery))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(LIUQIN_PREBUILT)/vendor_ramdisk/modules.load))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(addprefix $(LIUQIN_PREBUILT)/vendor_ramdisk/, $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(LIUQIN_PREBUILT)/vendor_ramdisk/modules.blocklist
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(LIUQIN_PREBUILT)/vendor_ramdisk/modules.load.recovery))
RECOVERY_MODULES := $(addprefix $(LIUQIN_PREBUILT)/vendor_ramdisk/, $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD))

BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(sort $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES) $(RECOVERY_MODULES))

# BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(LIUQIN_PREBUILT)/vendor_dlkm/modules.load))
# BOARD_VENDOR_KERNEL_MODULES := $(addprefix $(LIUQIN_PREBUILT)/vendor_dlkm/, $(BOARD_VENDOR_KERNEL_MODULES_LOAD))
# BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE :=  $(LIUQIN_PREBUILT)/vendor_dlkm/modules.blocklist

BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_MISSING_REQUIRED_MODULES := true

# Security patch level
VENDOR_SECURITY_PATCH := 2025-09-01

# Inherit from xiaomi sm8450-common
include device/xiaomi/sm8450-common/BoardConfigCommon.mk

# Inherit from the proprietary version
include vendor/xiaomi/liuqin/BoardConfigVendor.mk

DEVICE_PATH := device/xiaomi/liuqin

# Audio
AUDIO_FEATURE_ENABLED_CIRRUS_CALIBRATION_RESISTANCE := true

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/properties/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Screen density
TARGET_SCREEN_DENSITY := 480
