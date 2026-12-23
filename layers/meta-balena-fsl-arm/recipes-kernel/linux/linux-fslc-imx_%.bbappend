FILESEXTRAPATHS:append := ":${THISDIR}/${PN}"

inherit kernel-balena

# Disable commit SHA in kernel version string
SCMVERSION:imx8mm-lpddr4-evk = "n"

SRC_URI:append:imx8mm-lpddr4-evk = " \
        file://0002-disable-caam-jr2.patch \
        file://enable-iwlwifi.cfg \
        file://extra-kernel.cfg \
"


# The initramfs is bundled into the kernel image. kernel.bbclass passes
# CONFIG_INITRAMFS_SOURCE only on the make command line of the bundle build,
# so the built-in initramfs compression choice (which depends on a non-empty
# INITRAMFS_SOURCE) is never set and the kernel embeds the cpio uncompressed.
# Select gzip the same way.
KERNEL_EXTRA_ARGS:append:imx8mm-lpddr4-evk = " CONFIG_INITRAMFS_COMPRESSION_GZIP=y"
