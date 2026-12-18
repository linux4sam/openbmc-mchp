# OpenSSL 4 (blacksail) no longer provides the Engine API, so the U-Boot host
# tools (mkimage, dumpimage, fit_info, fdt_add_pubkey) fail to link against it.
# openembedded-core applies this patch to its own U-Boot in u-boot-common.inc,
# but the SRC_URI of u-boot-mchp replaces that list, so add it back from
# openembedded-core. Drop it once u-boot-mchp contains the change, which is
# submitted upstream:
# https://lore.kernel.org/u-boot/20260429180247.83091-1-ekovsky@redhat.com/
FILESEXTRAPATHS:prepend := "${COREBASE}/meta/recipes-bsp/u-boot/files:"

SRC_URI:append = " file://0001-Add-support-for-OpenSSL-Provider-API.patch"
