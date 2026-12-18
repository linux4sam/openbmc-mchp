FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " file://mmc-init-nogpt.sh"

do_install:append() {
    rm -f ${D}/init
    sed "s|@MMC_DEV@|${MMC_DEV}|g" ${UNPACKDIR}/mmc-init-nogpt.sh > ${WORKDIR}/mmc-init-nogpt.sh.subst
    install -m 0755 ${WORKDIR}/mmc-init-nogpt.sh.subst ${D}/init
}

do_install[vardeps] += "MMC_DEV"

# Upstream added util-linux for the sfdisk calls of its GPT init script
# (meta-phosphor 872d0ee9cf). mmc-init-nogpt.sh does not use sfdisk, and
# busybox provides the mount and switch_root it needs, as it did before.
# util-linux (with libsqlite3, libfdisk and libsmartcols) adds about 9 MB
# unpacked to the initramfs, and the kernel FIT then no longer fits in the
# 16 MB boot partition. The :remove only matches the package name
# "util-linux": if upstream switches to util-linux subpackages, check the
# initramfs size again.
RDEPENDS:${PN}:remove = "util-linux"
