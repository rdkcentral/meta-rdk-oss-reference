FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# Created by CVE pipeline for libsndfile1 1.0.31
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:kirkstone = " file://CVE-2025-52194_libsndfile1_1.0.31_fix.patch \
"
