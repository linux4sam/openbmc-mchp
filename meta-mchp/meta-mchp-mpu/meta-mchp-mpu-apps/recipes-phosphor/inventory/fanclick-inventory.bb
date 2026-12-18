SUMMARY = "Minimal static inventory for a fanclick fan controller"
DESCRIPTION = "Provides a /system inventory object for a fanclick"
PR = "r1"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"

inherit allarch
inherit phosphor-inventory-manager

SRC_URI = "file://fanclick-inventory.yaml"

do_install() {
    install -D ${UNPACKDIR}/fanclick-inventory.yaml ${D}${base_datadir}/events.d/fanclick-inventory.yaml
}

FILES:${PN} += "${base_datadir}/events.d/fanclick-inventory.yaml"