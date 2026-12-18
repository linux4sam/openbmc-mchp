FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PACKAGE_ARCH:sama7g5ek-sd = "${MACHINE_ARCH}"

DEPENDS:append:sama7g5ek-sd = " fanclick-inventory"
PACKAGECONFIG:append:sama7g5ek-sd = " associations"
SRC_URI:append:sama7g5ek-sd = " file://associations.json"

do_install:append:sama7g5ek-sd() {
    install -d ${D}${base_datadir}/events.d
    install -m 0644 ${UNPACKDIR}/associations.json ${D}${base_datadir}/associations.json
}
