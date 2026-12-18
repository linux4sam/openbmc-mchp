FILESEXTRAPATHS:prepend := "${THISDIR}/phosphor-fan:"

PACKAGECONFIG:append:sama7g5ek-sd = " json"

SRC_URI:append:sama7g5ek-sd = " file://presence.json \
                                file://monitor.json \
                                file://fans.json \
                                file://zones.json \
                                file://groups.json \
                                file://events.json"

do_configure:prepend:sama7g5ek-sd() {
    mkdir -p ${S}/monitor/config_files/${MACHINE}
    cp ${UNPACKDIR}/monitor.json ${S}/monitor/config_files/${MACHINE}/config.json

    mkdir -p ${S}/presence/config_files/${MACHINE}
    cp ${UNPACKDIR}/presence.json ${S}/presence/config_files/${MACHINE}/config.json

    mkdir -p ${S}/control/config_files/${MACHINE}
    cp ${UNPACKDIR}/fans.json ${S}/control/config_files/${MACHINE}/fans.json
    cp ${UNPACKDIR}/zones.json ${S}/control/config_files/${MACHINE}/zones.json
    cp ${UNPACKDIR}/groups.json ${S}/control/config_files/${MACHINE}/groups.json
    cp ${UNPACKDIR}/events.json ${S}/control/config_files/${MACHINE}/events.json
}
