#
# Copyright 2014 The Android Open-Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# First lunching is S, api_level is 31
PRODUCT_SHIPPING_API_LEVEL := 31
PRODUCT_DTBO_TEMPLATE := $(LOCAL_PATH)/dt-overlay.in
# Use the stock projector fstab: ext4 /data with software encryption.
PRODUCT_FSTAB_TEMPLATE := $(LOCAL_PATH)/fstab.in

# Build this projector as an Android TV (ATV) product.
# This must be set before device/rockchip/common/BoardConfig.mk and
# device/rockchip/common/device.mk are included.
TARGET_BOARD_PLATFORM_PRODUCT := atv

# Match the stock projector: no HDMI CEC feature or CEC HAL.
BOARD_DISABLE_HDMI_CEC := true

# No camera on this projector: atv_system.mk drops cameraserver when this is false.
PRODUCT_SUPPORTS_CAMERA := false

# Use the stock prebuilt kernel modules from vendor/rockchip/rk3326 instead of
# the BSP module paths. The guards in MaliTDVx.mk and incrementalfs.mk keep
# them from adding duplicate module paths.
BOARD_USE_PREBUILT_KERNEL_MODULES := true

include device/rockchip/common/build/rockchip/DynamicPartitions.mk
include device/rockchip/rk3326/rk3326_sgo/BoardConfig.mk
include device/rockchip/common/BoardConfig.mk

# The projector uses an AIC8800 combo WiFi/BT module. The Rockchip common
# BoardConfig enables Broadcom and Realtek Bluetooth by default. Disable them
# and build the AIC Bluetooth vendor library from hardware/aic instead.
# WiFi keeps BOARD_WLAN_DEVICE=auto, so the Rockchip WiFi HAL is built with
# the AIC WiFi HAL source from hardware/aic/wlan/wifi_hal.
# Note: hardware/broadcom/libbt checks for a non-empty value, so clear BCM
# instead of setting it to false.
BOARD_HAVE_BLUETOOTH_BCM :=
BOARD_HAVE_BLUETOOTH_RTK :=
BOARD_HAVE_BLUETOOTH_AIC := true

$(call inherit-product, device/rockchip/rk3326/device-common.mk)
$(call inherit-product, device/rockchip/common/device.mk)

# The stock projector formats userdata as ext4. device-common.mk defaults it
# to f2fs, so override it here to match our fstab.
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

PRODUCT_CHARACTERISTICS := tv

# Google ATV boot animation (replaces the Rockchip one in the atv branch of
# device/rockchip/common/device.mk).
PRODUCT_COPY_FILES += \
    device/google/atv/products/bootanimations/bootanimation.zip:$(TARGET_COPY_OUT_SYSTEM)/media/bootanimation.zip

# The atv branch of device/rockchip/common/device.mk skips the sensor HAL.
# The projector needs the accelerometer for tilt/keystone control.
PRODUCT_PACKAGES += \
    android.hardware.sensors@1.0-service \
    android.hardware.sensors@1.0-impl \
    sensors.rk30board \
    libalsautils

# Use the included LeanbackLauncher source as the TV home screen.
# It overrides the Rockchip prebuilt launchers (RKTvLauncher/ITVLauncher).
# Use LeanbackIME for TV text entry; do not include the tablet LatinIME.
PRODUCT_PACKAGES += \
    LeanbackIME \
    LeanbackLauncher

# Use the stock prebuilt kernel modules. The BSP kernel tree is only a stub,
# so the default Mali and incremental-fs module paths do not exist. The build
# installs these into vendor_dlkm/lib/modules and creates the
# /vendor/lib/modules symlink at runtime.
BOARD_VENDOR_KERNEL_MODULES := $(sort $(wildcard vendor/rockchip/rk3326/proprietary/vendor_dlkm/lib/modules/*.ko))

PRODUCT_NAME := rk3326_sgo
PRODUCT_DEVICE := rk3326_sgo
PRODUCT_BRAND := rockchip
PRODUCT_MODEL := rk3326_sgo
PRODUCT_MANUFACTURER := rockchip
PRODUCT_AAPT_PREF_CONFIG := mdpi

## add Rockchip properties
PRODUCT_PROPERTY_OVERRIDES += ro.sf.lcd_density=160

# Enable USB ADB by default. /product/etc/build.prop loads after /system and
# /vendor, so the generated "none" default would hide the system ADB setting.
PRODUCT_PRODUCT_PROPERTIES += persist.sys.usb.config=adb
