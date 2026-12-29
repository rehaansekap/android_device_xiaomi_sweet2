# Inherit from those products. Most specific first.
# Platform must be set before QCOM common makefiles are parsed
TARGET_BOARD_PLATFORM := sm6150

# Lineage power-libperfmgr (android.hardware.power IPower v7) is the power HAL.
# Must be set before vendor/aospa/target/product/aospa-target.mk -> device/qcom/common/common.mk
# is parsed (product config is read before BoardConfig in A17 envsetup.mk), otherwise
# vendor/qcom/opensource/power/power-vendor-product.mk adds the legacy qcom IPower v6
# HAL (power-v6.xml), which conflicts in VINTF with
# android.hardware.power-service.lineage.xml.
TARGET_PROVIDES_POWERHAL := true

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device.
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Inherit from AOSPA / PenguinOS target
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

# Identitas Perangkat: Xiaomi Redmi Note 12 Pro 4G (sweet2)
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := sweet2
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := Redmi Note 12 Pro 4G
PRODUCT_NAME := aospa_sweet2
PRODUCT_SYSTEM_DEVICE := sweet2
PRODUCT_SYSTEM_NAME := sweet_global2

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Fingerprint & Build Properties: Original Redmi Note 12 Pro 4G
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sweet_global2-user 13 TKQ1.221114.001 V816.0.13.0.THGMIXM release-keys" \
    BuildFingerprint=Redmi/sweet_global2/sweet:13/TKQ1.221114.001/V816.0.13.0.THGMIXM:user/release-keys \
    DeviceName=$(PRODUCT_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

# AOSPA / PenguinOS Maintainer
AOSPA_MAINTAINER := rehanseekap
PENGUIN_MAINTAINER := rehanseekap
TARGET_SCREEN_WIDTH := 1080

# Dexopt & watchdog tuning (first boot lebih toleran)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    dalvik.vm.dex2oat-threads=4 \
    dalvik.vm.boot-dex2oat-threads=4 \
    ro.hw_timeout_multiplier=2

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 1080

# AOSPA/CLO vendor/qcom/common holds prebuilt sets for newer QCOM platforms; sweet2
# uses its own vendor/xiaomi/sm6150-common blobs and does not inherit any of these
# components (TARGET_COMMON_QTI_COMPONENTS is empty). Exclude them from Soong bp
# scanning so their cross-version/32-bit variant references do not break analysis.
PRODUCT_SOURCE_ROOT_DIRS += -vendor/qcom/common

# FM: sweet2 ships the stock (Lineage-style) prebuilt FM stack from
# vendor/xiaomi/sm6150-common (vendor.qti.hardware.fm@1.0, -impl, fm_helium,
# libfm-hci). AOSPA's source fm_helium/libfm-hci and its HIDL FM interface
# (vendor.qti.hardware.fm@1.0) install the same files -> skip them.
PRODUCT_SOURCE_ROOT_DIRS += \
    -vendor/qcom/opensource/commonsys/fm/helium \
    -vendor/qcom/opensource/commonsys/fm/fm_hci \
    -vendor/aospa/interfaces/qcom/fm/1.0
