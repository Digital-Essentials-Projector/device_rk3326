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
include device/rockchip/rk3326/BoardConfig.mk
BUILD_WITH_GO_OPT := true

# Use bootanimation.zip; disable the Rockchip boot video (bootanimation.ts).
BOOT_VIDEO_ENABLE := false

# This projector has no camera. Do not build the camera provider, camera HALs
# or the external/virtual camera support from device/rockchip/common/modules/camera.mk.
BOARD_CAMERA_SUPPORT := false
BOARD_CAMERA_SUPPORT_EXT := false
BOARD_CAMERA_SUPPORT_VIR := false

# Projector features: HDMI input (RK628), HDMI/SPDIF audio and PQ/IEP.
BOARD_HDMI_IN_SUPPORT := true
BOARD_USES_LIBPQ := true
BOARD_SUPPORT_MULTIAUDIO := true

# Use the stock prebuilt kernel, DTB and resource image. The BSP kernel tree
# in this workspace is only a stub (kernel/configs), so it cannot be built.
TARGET_PREBUILT_KERNEL := device/rockchip/rk3326/rk3326_sgo/prebuilts/kernel
BOARD_PREBUILT_DTBIMAGE_DIR := device/rockchip/rk3326/rk3326_sgo/prebuilts/dtb
TARGET_PREBUILT_RESOURCE := device/rockchip/rk3326/rk3326_sgo/prebuilts/resource.img

# Keep the stock prebuilt modules unmodified (do not strip them).
BOARD_DO_NOT_STRIP_VENDOR_MODULES := true

TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_SMP := true

# AB image definition
BOARD_USES_AB_IMAGE := false
BOARD_ROCKCHIP_VIRTUAL_AB_ENABLE := false

ifeq ($(strip $(BOARD_USES_AB_IMAGE)), true)
    include device/rockchip/common/BoardConfig_AB.mk
    TARGET_RECOVERY_FSTAB := device/rockchip/rk3326/rk3326_r/recovery.fstab_AB
endif
