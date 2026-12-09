UBOOT_KCONFIG_SUPPORT = "1"
BALENA_UBOOT_DEVICE_TYPES = "usb mmc"
inherit resin-u-boot

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:nitrogen8mm = " \
    file://0001-nitrogen8mm_env-common-Force-using-default-environment.patch \
    file://balenaos_tweaks.cfg \
    file://0001-libfdt-Fix-invalid-version-warning.patch \
    file://0002-libfdt-Fix-build-with-python-3.10.patch \
    file://0003-scripts-dtc-pylibfdt-libfdt.i_shipped-Use-SWIG_AppendOutput.patch \
    file://0004-tools-Fall-back-to-importlib_resources-on-Python-3.6.patch \
    file://0005-binman-migrate-from-pkg_resources-to-importlib.patch \
"

BALENA_DEVICE_FDT_ADDR_VAR:nitrogen8mm = "a_fdt"
BALENA_DEVICE_KERNEL_ADDR_VAR:nitrogen8mm = "a_zImage"
