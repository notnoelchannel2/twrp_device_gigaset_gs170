DEVICE_PATH := device/gigaset/GS170

# MediaTek MT6737M, 4x Cortex-A53
TARGET_BOARD_PLATFORM := mt6737m
TARGET_BOOTLOADER_BOARD_NAME := mt6735
TARGET_NO_BOOTLOADER := true

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53

# Kernel and load addresses, copied from the stock recovery image header.
# The device tree is appended to the kernel.
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 androidboot.selinux=permissive
BOARD_KERNEL_BASE := 0x40078000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x03f88000 --second_offset 0x00e88000 --tags_offset 0x0df88000

# Assumed: other MT6737 phones on this board use 16 MB. Not confirmed on the GS170.
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16777216
BOARD_FLASH_BLOCK_SIZE := 131072
TARGET_USERIMAGES_USE_EXT4 := true

TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab

# Screen: 720x1280. The panel is mounted upside down, so the picture has to be
# turned by 180 degrees. The touch panel already reports upright coordinates.
TW_THEME := portrait_hdpi
TW_ROTATION := 180
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"
RECOVERY_GRAPHICS_FORCE_USE_LINELENGTH := true
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 120
TW_INPUT_BLACKLIST := "m_acc_input\x0am_alsps_input"
TW_NO_CPU_TEMP := true

# Storage: /data/media is the internal storage, plus a microSD card and USB OTG
RECOVERY_SDCARD_ON_DATA := true
BOARD_HAS_NO_REAL_SDCARD := true

# The stock kernel only unpacks gzip ramdisks, and the image must stay small
TW_EXCLUDE_NANO := true
TW_EXCLUDE_BASH := true
TW_EXCLUDE_PYTHON := true
TW_EXCLUDE_TZDATA := true
TW_EXCLUDE_ENCRYPTED_BACKUPS := true

# Not set: TW_INCLUDE_CRYPTO. Stock data encryption uses a key held by the
# TrustKernel secure area, and TWRP has no driver for that.
