EXTRA_OEMESON:append = " -Dhttp-body-limit=100 \
                         -Dredfish-dbus-log=enabled \
                       "

FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

# Fix the web UI being served empty to browsers that accept zstd (bmcweb 86a6fab).
# Remove when the bmcweb SRCREV includes upstream commit 5f15b5f0.
SRC_URI:append = " file://0001-http-zstd-do-not-attempt-compressing-already-opened-files.patch"
