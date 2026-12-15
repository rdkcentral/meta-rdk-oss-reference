SUMMARY = "libarchive"
DESCRIPTION = "A C library for reading and writing streaming archives"
SECTION = "libs"
HOMEPAGE = "https://github.com/libarchive/libarchive"

LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://COPYING;md5=d499814247adaee08d88080841cb5665"

PR="r0"

# openssl will provide libcrypto
DEPENDS = "zlib bzip2 openssl expat zstd"

LIBARCHIVE_TAG="v3.6.1"

SRC_URI = "git://github.com/libarchive/libarchive.git;protocol=https;nobranch=1"
SRCREV = "6c3301111caa75c76e1b2acb1afb2d71341932ef"

S = "${UNPACKDIR}/libarchive-${PV}"

inherit pkgconfig autotools

PACKAGE_BEFORE_PN += "${PN}-extras"
FILES:${PN}-extras = " \
    ${bindir}/bsdtar \
    ${bindir}/bsdcpio \
    ${bindir}/bsdcat \
"
