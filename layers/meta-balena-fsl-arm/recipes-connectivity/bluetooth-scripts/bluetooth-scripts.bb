SUMMARY = "Unblock the Bluetooth radios of the Nitrogen8M Mini family"
DESCRIPTION = "The Boundary kernel starts every Bluetooth rfkill switch \
blocked. This service unblocks them when hci0 appears, as the releases \
before the 6.1 kernel did."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

inherit allarch systemd

SRC_URI = "file://nitrogen8mm-hci.service"

S = "${UNPACKDIR}"

do_install() {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${UNPACKDIR}/nitrogen8mm-hci.service ${D}${systemd_system_unitdir}
}

SYSTEMD_SERVICE:${PN} = "nitrogen8mm-hci.service"

RDEPENDS:${PN} = "util-linux-rfkill"

COMPATIBLE_MACHINE = "nitrogen8mm"
