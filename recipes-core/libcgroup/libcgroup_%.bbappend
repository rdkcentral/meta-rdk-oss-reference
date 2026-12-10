FILESEXTRAPATHS:append := ":${THISDIR}/${BPN}"
RDEPENDS:${PN} += "bash"
inherit systemd
SRC_URI:append = " ${@'file://init-3.2.0.patch' if d.getVar('PV') == '3.2.0' else 'file://init.patch'} \
                   file://cgconfig.conf \
                   file://cgrules.conf \
                   file://cgconfig.service \
                   file://cgrules.service \
                 "
EXTRA_OECONF:append = " --enable-initscript-install"

PACKAGECONFIG:remove = "systemd"

do_install:append () {
        install -d ${D}${sysconfdir}
        install -m 0755 ${UNPACKDIR}/cgconfig.conf ${D}${sysconfdir}/
        install -m 0755 ${UNPACKDIR}/cgrules.conf ${D}${sysconfdir}/
        install -D -m644 ${UNPACKDIR}/cgconfig.service ${D}${systemd_unitdir}/system/cgconfig.service
        install -D -m644 ${UNPACKDIR}/cgrules.service ${D}${systemd_unitdir}/system/cgrules.service
}

SYSTEMD_SERVICE:${PN} = "cgconfig.service cgrules.service"

FILES:${PN} += " \
                 ${sysconfdir}/cgconfig.conf \
                 ${sysconfdir}/cgrules.conf \
                 ${systemd_unitdir}/system/cgconfig.service \
                 ${systemd_unitdir}/system/cgrules.service \
               "
# From meta-middleware-development/recipes-oem-element-amlogic/libcgroup/libcgroup_%.bbappend
do_install:append() {
	sed -i 's/basic.target//g' ${D}/${systemd_unitdir}/system/cgconfig.service
	sed -i -e '/After=.*/aDefaultDependencies=no' ${D}${systemd_unitdir}/system/cgconfig.service
	sed -i -e '/Before=/d' ${D}${systemd_unitdir}/system/cgconfig.service
	sed -i 's/basic.target//g' ${D}/${systemd_unitdir}/system/cgrules.service
	sed -i -e '/After=.*/aDefaultDependencies=no' ${D}${systemd_unitdir}/system/cgrules.service
	sed -i -e '/Before=/d' ${D}${systemd_unitdir}/system/cgrules.service
}
