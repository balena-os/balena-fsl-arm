# The BD-SDMAC on the Boundary i.MX8M boards uses the qcacld driver of the
# Summit backports, which the "bdimx8" configuration builds (the default
# "bdsdmac" configuration does not). Same choice as meta-boundary:
# https://github.com/boundarydevices/meta-boundary/blob/scarthgap/dynamic-layers/summit-radio/recipes-bsp/summit-backports/kernel-module-bdsdmac-backports.bbappend
BACKPORTS_CONFIG = "${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'bdimx8', 'bdimx8_nbt', d)}"

# qcacld needs the kernel's own stdarg.h: including it from
# STAGING_KERNEL_DIR makes kernel headers win over the libc ones and
# breaks the build, so copy only this file into the driver sources
# (taken from the meta-boundary bbappend above).
addtask export_sources after do_patch before do_configure
do_export_sources[depends] += "virtual/kernel:do_shared_workdir"

do_export_sources() {
    install ${STAGING_KERNEL_DIR}/include/linux/stdarg.h \
        ${S}/drivers/net/wireless/summit/qcacld/CORE/VOSS/inc
}
