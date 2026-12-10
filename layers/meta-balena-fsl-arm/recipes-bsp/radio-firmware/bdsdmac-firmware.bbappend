# From the 6.1 kernel on, the Boundary device trees declare the BD-SDMAC
# Bluetooth as a "qcom,qca9377-bt" serdev device, so the kernel QCA driver
# (hci_qca/btqca) attaches it and downloads the firmware itself, instead of
# hciattach. The chip reports SoC version 0x00230302 and the driver requests
# qca/rampatch_00230302.bin and qca/nvm_00230302.bin. The package ships the
# same firmware under the names hciattach used (patch version 0x111), so
# provide the names the driver asks for.
#
# The NVM file carries a placeholder BD address (tag 2, 61:47:AA:10:31:02)
# that overrides the address programmed in the module. The Boundary hciattach
# used on kirkstone removed that tag before the download, so each module kept
# its own address. The kernel driver sends the file as it is: every board
# gets the placeholder, and the Summit btqca marks the controller
# unconfigured because of it. Install the NVM without that tag.
#
# Layout: a 4-byte TLV header (type 2, 24-bit length 0x821), then the tags,
# each with a 12-byte header (id, length, two reserved words) and its data.
# Tag 2 is the first one; removing it (12 + 6 bytes) makes the length 0x80f.
do_install:append() {
    qca=${D}${nonarch_base_libdir}/firmware/qca
    ln -sf tfbtfw11.tlv $qca/rampatch_00230302.bin

    head=$(od -An -tx1 -N22 $qca/tfbtnv11.bin | tr -d ' \n')
    expected=02210800020006000000000000000000023110aa4761
    if [ "$head" != "$expected" ]; then
        bbfatal "tfbtnv11.bin does not start with the expected BD address tag: $head"
    fi
    printf '\002\017\010\000' > $qca/nvm_00230302.bin
    tail -c +23 $qca/tfbtnv11.bin >> $qca/nvm_00230302.bin
    chmod 0644 $qca/nvm_00230302.bin
}
