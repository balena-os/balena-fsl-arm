# summit-supplicant is Ezurio's fork of wpa_supplicant, versioned with the
# radio stack (PV = RADIO_VERSION, e.g. 14.8.0.13). By default the CVE tools
# (cve-check, vex, SPDX and cyclonedx-export) look it up as
# "summit-supplicant" at that version, which matches no CVE. Map it to the
# wpa_supplicant release its sources are based on, as the wpa-supplicant
# recipe in openembedded-core does, so that its CVEs are reported.
CVE_PRODUCT = "wpa_supplicant"

# summit_supplicant-src-14.8.0.13 is the hostap_2_11 tree with Ezurio's
# changes. Update this together with RADIO_VERSION in meta-summit-radio.
SUMMIT_SUPPLICANT_CVE_BASE[14.8.0.13] = "2.11"
CVE_VERSION = "${@d.getVarFlag('SUMMIT_SUPPLICANT_CVE_BASE', d.getVar('PV')) or ''}"

python () {
    if not d.getVar('CVE_VERSION'):
        bb.fatal("summit-supplicant %s: no wpa_supplicant base version in "
                 "SUMMIT_SUPPLICANT_CVE_BASE. Check the hostap release the "
                 "new sources are based on and the CVE_STATUS entries."
                 % d.getVar('PV'))
}

# Check the mapping against the sources: Ezurio keeps the upstream
# '#define VERSION_STR "<hostap release>"' line in src/common/version.h
# before redefining VERSION_STR with its own version.
python do_check_cve_base () {
    import re

    path = os.path.join(d.getVar('S'), 'src', 'common', 'version.h')
    with open(path) as f:
        m = re.search(r'^#define\s+VERSION_STR\s+"([^"]+)"', f.read(), re.M)
    if not m:
        bb.fatal("Could not find the hostap release in %s" % path)
    if m.group(1) != d.getVar('CVE_VERSION'):
        bb.fatal("summit-supplicant %s is based on wpa_supplicant %s, but "
                 "SUMMIT_SUPPLICANT_CVE_BASE says %s. Update it and review "
                 "the CVE_STATUS entries."
                 % (d.getVar('PV'), m.group(1), d.getVar('CVE_VERSION')))
}
addtask check_cve_base after do_patch before do_configure

# Same as the wpa-supplicant recipe in openembedded-core.
CVE_STATUS[CVE-2024-5290] = "not-applicable-platform: this only affects Ubuntu and other platforms patching wpa-supplicant"

# Both upstream commits (726432d7622c and 339a334551ca, the patches that
# openembedded-core carries for 2.11) are in radius_client_receive() of the
# 14.8.0.13 sources.
CVE_STATUS[CVE-2025-24912] = "backported-patch: fixed in the summit-supplicant sources"

# CVE-2026-58374 (w1.fi security advisory 2026-1) is not fixed in 14.8.0.13
# and is left reported on purpose.
