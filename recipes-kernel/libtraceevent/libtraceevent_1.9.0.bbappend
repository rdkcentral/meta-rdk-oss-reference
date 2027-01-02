FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = "${@bb.utils.contains('DISTRO_FEATURES', 'kernel_5.4', ' file://0001-btf-support-older-kernel-headers.patch', '', d)}"
