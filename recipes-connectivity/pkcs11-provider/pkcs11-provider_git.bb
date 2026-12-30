SUMMARY = "OpenSSL 3.x provider to access Hardware and Software Tokens using PKCS#11"
DESCRIPTION = "This is an OpenSSL 3.x provider to access Hardware and Software Tokens \
using the PKCS#11 Cryptographic Token Interface."
HOMEPAGE = "https://github.com/openssl-projects/pkcs11-provider"
SECTION = "libs"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://COPYING;md5=b53b787444a60266932bd270d1cf2d45"

PV = "1.2.0"
PR = "r0"
# Tag v1.2.0
SRCREV = "c7a5c8b62a0ff012b16574f01651254ef7e664ee"

SRC_URI = "git://github.com/openssl-projects/pkcs11-provider.git;protocol=https;branch=main"

S = "${WORKDIR}/git"

DEPENDS = "openssl p11-kit"

inherit autotools meson pkgconfig

FILES:${PN} += "${libdir}/ossl-modules/*"

BBCLASSEXTEND = "native"
