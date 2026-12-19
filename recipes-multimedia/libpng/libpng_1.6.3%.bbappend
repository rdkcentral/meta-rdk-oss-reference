FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " \
        file://libpng-1.6.38-apng.patch \
        "

SRC_URI:append:kirkstone = " file://CVE-2025-64720_libpng_1.6.39_fix.patch \
"
