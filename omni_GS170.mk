$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, vendor/omni/config/common.mk)

PRODUCT_DEVICE := GS170
PRODUCT_NAME := omni_GS170
PRODUCT_BRAND := Gigaset
PRODUCT_MODEL := Gigaset GS170
PRODUCT_MANUFACTURER := Gigaset
