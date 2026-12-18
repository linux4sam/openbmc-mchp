FILESEXTRAPATHS:append := ":${THISDIR}/${PN}"

PACKAGE_ARCH:sama7g5ek-sd = "${MACHINE_ARCH}"

SRC_URI:append:sama7g5ek-sd = " file://sama7g54_demo.json"

# Replace the upstream configurations, which are in one subfolder per vendor,
# with the demo configuration
do_install:append:sama7g5ek-sd() {
    rm -rf ${D}${datadir}/entity-manager/configurations/*
    install -d ${D}${datadir}/entity-manager/configurations
    install -m 0444 ${UNPACKDIR}/sama7g54_demo.json ${D}${datadir}/entity-manager/configurations
}
