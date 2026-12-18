# OpenBMC settings for the Microchip MPU SD card machines.
#
# Included through conf/distro/include/openbmc-phosphor/${MACHINE}.inc, which
# the openbmc-phosphor distro includes after the machine configuration. This
# keeps the machine .conf files identical to the ones in meta-mchp.

# eMMC-style A/B update flow (phosphor-mmc), adapted to MBR SD cards
require conf/distro/include/phosphor-mmc.inc
require conf/machine/include/obmc-bsp-common.inc

# The SD update tarball (mchp-sd) replaces the upstream eMMC image types
IMAGE_FSTYPES:remove = "wic.xz"
IMAGE_FSTYPES:remove = "mmc-ext4-tar"
IMAGE_FSTYPES += " mchp-sd"

# A/B SD card layout, expanded with MMC_DEV and the partition sizes
WKS_FILE = "sdimage-obmc.wks.in"

# Needed for wic
EXTRA_IMAGEDEPENDS += "dosfstools-native mtools-native"

# The kernel FIT image carries the initramfs that mounts the A/B root filesystem
INITRAMFS_IMAGE_BUNDLE = "1"

# SD card device as seen by Linux
MMC_DEV ?= "mmcblk0"

# The mchp-sd update tarball is signed with the in-repo OpenBMC.priv, as on
# wrynose. Keep signing with it until these machines set their own SIGNING_KEY.
ALLOW_INSECURE_SIGNING ?= "1"
