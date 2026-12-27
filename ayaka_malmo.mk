#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

# Inherit from malmo device
$(call inherit-product, device/motorola/malmo/device.mk)

# Device identifiers
PRODUCT_DEVICE := malmo
PRODUCT_NAME := ayaka_malmo
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g85 5G
PRODUCT_MANUFACTURER := motorola

# Ayaka stuff.
AYAKA_MAINTAINER := whyakari
WITH_GMS := true
IS_OFFICIAL := true

# AyakaUI Device Information
AYAKA_DEVICE_NAME := Moto_G85_5G
AYAKA_SOC := Snapdragon_6s_Gen_3
AYAKA_BATTERY := 5000_mAh
AYAKA_SCREEN := P_OLED

# Export AyakaUI Device Properties
PRODUCT_SYSTEM_PROPERTIES += \
    ro.ayaka.device.name=$(AYAKA_DEVICE_NAME) \
    ro.ayaka.device.processor=$(AYAKA_SOC) \
    ro.ayaka.device.battery=$(AYAKA_BATTERY) \
    ro.ayaka.device.screen=$(AYAKA_SCREEN)

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="malmo_g-user 16 W1UOS36M-W1-ST31 c4123 release-keys" \
    BuildFingerprint=motorola/malmo_g/msi:16/W1UOS36M-W1-ST31/c4123:user/release-keys \
    DeviceName=malmo \
    DeviceProduct=malmo_g

# GMS
PRODUCT_GMS_CLIENTID_BASE := android-motorola
