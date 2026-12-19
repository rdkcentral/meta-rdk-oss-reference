FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# Created by CVE pipeline for glib-2.0 2.74.6
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:kirkstone = " file://CVE-2025-14512_glib-2.0_2.74.6_fix.patch \
"
