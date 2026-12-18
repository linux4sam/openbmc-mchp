FILESEXTRAPATHS:prepend := "${THISDIR}/phosphor-software-manager:"
SRC_URI:append = " file://0001-obmc-flash-bmc-mchp-by-label.patch \
                   file://obmc-flash-mmc-mount-no-hostfw.conf \
                 "

# The patch applies to the SRCREV set in
# meta-phosphor/recipes-phosphor/flash/phosphor-software-manager.inc
# (checked at 2384c085). The SRCREV is not pinned here because the base
# recipe's meson options follow that revision (e.g. spi-flash-software-update).
# If a SRCREV bump breaks the patch, refresh the patch.

# Add e2fsprogs to the build to include tune2fs
DEPENDS += "e2fsprogs"

# Ensure the tune2fs tool is included in the runtime dependencies
RDEPENDS_${PN} += "e2fsprogs-tune2fs"

do_install:append() {
    # Substitute @MMC_DEV@ with the value from MMC_DEV in the installed script
    sed -i "s|@MMC_DEV@|${MMC_DEV}|g" ${D}${bindir}/obmc-flash-bmc

    install -d ${D}${systemd_system_unitdir}/obmc-flash-mmc-mount.service.d
    install -m 0644 ${UNPACKDIR}/obmc-flash-mmc-mount-no-hostfw.conf \
        ${D}${systemd_system_unitdir}/obmc-flash-mmc-mount.service.d/
}

FILES:${PN}-updater-mmc += "${systemd_system_unitdir}/obmc-flash-mmc-mount.service.d"

do_install[vardeps] += "MMC_DEV"