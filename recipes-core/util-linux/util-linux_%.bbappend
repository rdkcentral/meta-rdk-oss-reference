# Headers before Linux 5.12 lack mount_setattr.
PACKAGECONFIG:remove:class-target = "${@'libmount-mountfd-support' if d.getVar('PREFERRED_VERSION_linux-libc-headers') and bb.utils.vercmp_string(d.getVar('PREFERRED_VERSION_linux-libc-headers').rstrip('%'), '5.12') < 0 else ''}"

RRECOMMENDS:${PN}:remove = " \
                           ${PN}-addpart \ 
                           ${PN}-cfdisk \ 
                           ${PN}-chcpu \ 
                           ${PN}-chfn \ 
                           ${PN}-chmem \ 
                           ${PN}-choom \ 
                           ${PN}-chsh \ 
                           ${PN}-col \ 
                           ${PN}-colcrt \ 
                           ${PN}-colrm \ 
                           ${PN}-column \ 
                           ${PN}-ctrlaltdel \ 
                           ${PN}-delpart \ 
                           ${PN}-fincore \ 
                           ${PN}-findmnt \ 
                           ${PN}-fsck.cramfs \ 
                           ${PN}-hardlink \ 
                           ${PN}-ipcmk \ 
                           ${PN}-ipcrm \ 
                           ${PN}-ipcs \ 
                           ${PN}-irqtop \ 
                           ${PN}-isosize \ 
                           ${PN}-ldattach \ 
                           ${PN}-look \ 
                           ${PN}-lsblk \ 
                           ${PN}-lscpu \ 
                           ${PN}-lsipc \ 
                           ${PN}-lsirq \ 
                           ${PN}-lslocks \ 
                           ${PN}-lslogins \ 
                           ${PN}-lsmem \ 
                           ${PN}-lsns \ 
                           ${PN}-mkfs \ 
                           ${PN}-mkfs.cramfs \ 
                           ${PN}-namei \ 
                           ${PN}-partx \ 
                           ${PN}-rename \ 
                           ${PN}-resizepart \ 
                           ${PN}-scriptlive \ 
                           ${PN}-scriptreplay \ 
                           ${PN}-setarch \ 
                           ${PN}-setterm \ 
                           ${PN}-swaplabel \ 
                           ${PN}-uclampset \ 
                           ${PN}-ul \ 
                           ${PN}-uuidd \ 
                           ${PN}-uuidparse \ 
                           ${PN}-wdctl \ 
                           ${PN}-whereis \ 
                           ${PN}-write \ 
                           ${PN}-zramctl \
                          "
RDEPENDS:${PN}-bash-completion:remove:wrynose = " \
    ${PN}-lsblk \
"

RDEPENDS:${PN}-swaponoff:remove:wrynose = " \
    ${PN}-swapoff \
    ${PN}-swapon \
"
#TARGET_LDFLAGS:append:pn-util-linux = " -Wl,-z,nodlopen"
