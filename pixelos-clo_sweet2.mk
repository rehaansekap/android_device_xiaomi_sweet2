# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device.
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Disable EPPE check
TARGET_DISABLE_EPPE := true

# Inherit PixelOS-CLO / PixelOS stuff.
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

# Identitas Perangkat: Xiaomi Redmi Note 12 Pro 4G (sweet2)
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := sweet2
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := Redmi Note 12 Pro 4G
PRODUCT_NAME := custom_sweet2
PRODUCT_SYSTEM_DEVICE := sweet2
PRODUCT_SYSTEM_NAME := sweet_global2

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Fingerprint & Build Properties: Original Redmi Note 12 Pro 4G
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sweet_global2-user 13 TKQ1.221114.001 V816.0.13.0.THGMIXM release-keys" \
    BuildFingerprint=Redmi/sweet_global2/sweet:13/TKQ1.221114.001/V816.0.13.0.THGMIXM:user/release-keys \
    DeviceName=$(PRODUCT_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

# PixelOS-CLO Specific Settings
# Maintainer: rehanseekap (PixelOS-CLO vendor/custom has no maintainer
# variable like SHINKAI_MAINTAINER / RISING_MAINTAINER, so it is recorded
# here as a build property instead)
TARGET_SCREEN_WIDTH := 1080
TARGET_SUPPORTS_QUICK_TAP := false

# Jangan pakai fingerprint canary bawaan vendor/custom (tidak tersertifikasi
# Google -> Play Integrity DEVICE gagal). Pakai fingerprint device di atas.
TARGET_ENABLE_FP_OVERRIDE := false

# TARGET_NO_RECOVERY=true (OrangeFox) leaves BUILDING_RECOVERY_IMAGE empty,
# which leaves recovery_fstab empty, which makes build_ota_package=false,
# so the OTA zip is never created and `m pixelos` fails at packaging.
# Force building the recovery image so the OTA package is generated.
# Note: the recovery image will be included in the zip; re-flash OrangeFox
# afterwards if it gets overwritten when flashing the ROM.
PRODUCT_BUILD_RECOVERY_IMAGE := true

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.build.maintainer=rehanseekap \
    ro.build.product=$(PRODUCT_DEVICE)

# Dexopt & watchdog tuning (first boot lebih toleran)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    dalvik.vm.dex2oat-threads=4 \
    dalvik.vm.boot-dex2oat-threads=4 \
    ro.hw_timeout_multiplier=2
