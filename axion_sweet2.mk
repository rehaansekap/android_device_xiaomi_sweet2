#
# AxionOS for Xiaomi Redmi Note 12 Pro 4G (sweet2)
# GMS / full variant
#

# Device codename for Axion/Lineage version.mk
LINEAGE_BUILD := sweet2

# Base AOSP product definitions
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Device configuration
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Axion / Lineage flags (must be set before inheriting common)
TARGET_DISABLE_EPPE := true
WITH_GMS := true
TARGET_GAPPS_VARIANT := gms
TARGET_INCLUDE_GOOGLE_TELECOMM := true
TARGET_INCLUDE_PARTNER_SETUP := true

# Axion feature flags
TARGET_INCLUDE_AXFX := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_ENABLE_BLUR := true
TARGET_BUILD_DEVICE_AS_WEBCAM := true
TARGET_DISABLE_MATLOG := true
TARGET_TOUCH_BOOST_SUPPORTED := true
TARGET_NEEDS_DOZE_FIX := false
TARGET_DOZE_TAP_PULSE_SUPPORTED := false
TARGET_DOZE_DOUBLE_TAP_PULSE_SUPPORTED := false
TARGET_DOZE_PICKUP_PULSE_SUPPORTED := false
TARGET_DOZE_SIDE_FPS_PULSE_SUPPORTED := false
HBM_SUPPORTED := false
BYPASS_CHARGE_SUPPORTED := false
TARGET_ENABLES_IMS_OVERRIDES := false
TARGET_DISABLES_LIBPERF := false
TARGET_USE_BORE_SCHED := false
TARGET_USE_LATENCY_SCHED := false
TARGET_NEEDS_VULKAN_MEDIA_FIX := false
PERF_DEFAULT_GOV := schedutil
PERF_ANIM_OVERRIDE := false

# Axion device information
AXION_MAINTAINER := rehaansekap
AXION_PROCESSOR := Snapdragon_732G
AXION_CAMERA_REAR_INFO := 108,8,2,2
AXION_CAMERA_FRONT_INFO := 16

# CPU cluster mapping for Snapdragon 732G (6x A55 + 2x A76)
AXION_CPU_SMALL_CORES := 0,1,2,3,4,5
AXION_CPU_BIG_CORES := 6,7
AXION_CPU_BG := 0-2
AXION_CPU_FG := 0-7
AXION_CPU_LIMIT_BG := 0-1
AXION_CPU_UNLIMIT_UI := 0-7
AXION_CPU_LIMIT_UI := 0-5
AXION_CPU_DISPLAY := 6-7
AXION_CPU_AUDIO := 0-3

# Common LineageOS + AxionOS configuration
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product-if-exists, vendor/gms/products/gms.mk)
$(call inherit-product, device/axion/common/config/defaults_common.mk)

# Device identity
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := sweet2
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := Redmi Note 12 Pro 4G
PRODUCT_NAME := axion_sweet2
PRODUCT_SYSTEM_DEVICE := sweet2
PRODUCT_SYSTEM_NAME := sweet_global2

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Original Redmi Note 12 Pro 4G fingerprint & build properties
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sweet_global2-user 13 TKQ1.221114.001 V816.0.13.0.THGMIXM release-keys" \
    BuildFingerprint=Redmi/sweet_global2/sweet:13/TKQ1.221114.001/V816.0.13.0.THGMIXM:user/release-keys \
    DeviceName=$(PRODUCT_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.build.maintainer=rehaansekap \
    ro.build.product=$(PRODUCT_DEVICE) \
    dalvik.vm.dex2oat-threads=4 \
    dalvik.vm.boot-dex2oat-threads=4 \
    ro.hw_timeout_multiplier=2

TARGET_BOOT_ANIMATION_RES := 1080
TARGET_SCREEN_WIDTH := 1080
