# stdexec uses the yield instruction on every 32-bit ARM core, but ARMv5
# (sam9x60, sam9x75) does not have it, so sdbusplus fails to build. The
# Cortex-A machines are not affected, so apply the fix on ARMv5 only.
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:armv5 = " file://0001-stop_token-do-not-use-yield-on-ARM-cores-without-it.patch"
