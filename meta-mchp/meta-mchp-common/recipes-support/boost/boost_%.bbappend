# Boost 1.92 builds libboost_context.so with a text relocation on ARM cores
# older than ARMv7 (sam9x60, sam9x75), which fails the textrel QA check. The
# Cortex-A machines are not affected, so apply the fix on ARMv5 only.
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:armv5 = " file://0001-context-use-adr-in-ARM-state-on-ARM-cores-older-than-ARMv7.patch"
