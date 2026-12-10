IMAGE_FSTYPES:append:nitrogen8mm = " balenaos-img"
BALENA_IMAGE_BOOTLOADER:nitrogen8mm = "u-boot"
BALENA_BOOT_PARTITION_FILES:nitrogen8mm = " \
    imx8mm-nitrogen8mm.dtb:/imx8mm-nitrogen8mm.dtb \
    imx8mm-nitrogen8mm_rev2.dtb:/imx8mm-nitrogen8mm_rev2.dtb \
    imx8mm-nitrogen8mm_rev2-m4.dtb:/imx8mm-nitrogen8mm_rev2-m4.dtb \
    boot.scr-${MACHINE}:/boot.scr \
    imx-boot:/imx-boot \
"

BALENA_BOOT_PARTITION_FILES:nitrogen8mm-dwe = " \
    imx8mm-dwe.dtb:/imx8mm-dwe.dtb \
    boot.scr-${MACHINE}:/boot.scr \
    imx-boot:/imx-boot \
"

BALENA_BOOT_SIZE:imx8mm-lpddr4-evk = "131072"
IMAGE_ROOTFS_SIZE:imx8mm-lpddr4-evk = "1048576"
IMAGE_FSTYPES:append:imx8mm-lpddr4-evk = " balenaos-img"
BALENA_IMAGE_BOOTLOADER:imx8mm-lpddr4-evk = "u-boot-imx"
BALENA_BOOT_PARTITION_FILES:imx8mm-lpddr4-evk = " \
    ${KERNEL_IMAGETYPE}${KERNEL_INITRAMFS}-${MACHINE}.bin:/${KERNEL_IMAGETYPE} \
    imx8mm-evk.dtb:/imx8mm-evk.dtb \
    imx-boot:/imx-boot \
"

IMAGE_CMD:balenaos-img:append:imx8mm-lpddr4-evk () {
    dd if=${DEPLOY_DIR_IMAGE}/imx-boot of=${BALENA_RAW_IMG} conv=notrunc seek=33 bs=1024
}

# up the rootfs size to be safe for future increases
IMAGE_ROOTFS_SIZE:emgw3 = "409600"

BALENA_BOOT_PARTITION_FILES:emgw3 = " \
    imx8mm-em.dtb:/imx8mm-em.dtb \
    boot.scr-${MACHINE}:/boot.scr \
    imx-boot:/imx-boot \
"

IMAGE_INSTALL:append:nitrogen8mm = " \
	kernel-module-imx-gpu-viv \
	kernel-module-bdsdmac-backports \
	bdsdmac-firmware \
	bluetooth-scripts \
	u-boot-script-boundary \
	kernel-devicetree \
"

IMAGE_INSTALL:append:emgw3 = " \
	gecko-uart \
"

IMAGE_INSTALL:append:imx8mm-lpddr4-evk = " \
       linux-firmware-iwlwifi \
       kernel-devicetree \
       pciutils \
"

DEPENDS:append:imx8mm-lpddr4-evk = " imx-boot"

# the BSP sets this variable so let's unset it since this makes our build fail
unset ROOTFS_SIZE

BALENA_BOOT_SIZE:emgw3 = "40960"
BALENA_STATE_SIZE:emgw3 = "20480"
BALENA_STATE_SIZE:imx8mm-lpddr4-evk = "20480"
IMAGE_ROOTFS_SIZE:nitrogen8mm-dwe = "327680"
BALENA_BOOT_SIZE:nitrogen8mm-dwe = "40960"
BALENA_STATE_SIZE:nitrogen8mm-dwe = "20480"
IMAGE_ROOTFS_SIZE:nitrogen8mm = "327680"
BALENA_BOOT_SIZE:nitrogen8mm = "40960"
BALENA_STATE_SIZE:nitrogen8mm = "20480"

# imx-boot is part of BALENA_BOOT_PARTITION_FILES, which the boot partition
# collects from DEPLOY_DIR_IMAGE, but meta-balena only makes
# do_image_balenaos_img wait for the bootloader deploy. Wait for the recipe
# that deploys imx-boot: u-boot-boundary (imx-boot-container) on the
# nitrogen8mm family, imx-boot on imx8mm-lpddr4-evk.
IMX_BOOT_DEPLOY_TASK = ""
IMX_BOOT_DEPLOY_TASK:nitrogen8mm = "virtual/bootloader:do_deploy"
IMX_BOOT_DEPLOY_TASK:imx8mm-lpddr4-evk = "imx-boot:do_deploy"
do_resin_boot_dirgen_and_deploy[depends] += "${IMX_BOOT_DEPLOY_TASK}"

# systemd recommends systemd-mime, which brings shared-mime-info-data
# (about 5 MiB of MIME type definitions) that balenaOS does not use.
# meta-balena's BAD_RECOMMENDATIONS for shared-mime-info does not catch it
# because systemd-mime depends on it.
BAD_RECOMMENDATIONS += "systemd-mime"
