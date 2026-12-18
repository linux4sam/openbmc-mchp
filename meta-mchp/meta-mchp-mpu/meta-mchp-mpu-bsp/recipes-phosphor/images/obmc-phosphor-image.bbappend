inherit image_types_mchp

# sdimage-obmc.wks.in is expanded by image_types_wic.bbclass, which silently
# drops unset variables. Check them before the partition layout is written.
python do_check_obmc_wks_vars() {
    for var in ('MMC_DEV', 'BOOT_PARTITION_SIZE_MB', 'ROFS_PARTITION_SIZE_MB', 'RWFS_PARTITION_SIZE_MB'):
        if not d.getVar(var):
            bb.fatal("%s is not set; it is required by sdimage-obmc.wks.in" % var)
}
do_check_obmc_wks_vars[vardeps] += "MMC_DEV BOOT_PARTITION_SIZE_MB ROFS_PARTITION_SIZE_MB RWFS_PARTITION_SIZE_MB"
python () {
    if d.getVar('WKS_FILE') == 'sdimage-obmc.wks.in' and 'wic' in (d.getVar('IMAGE_FSTYPES') or '').split():
        bb.build.addtask('do_check_obmc_wks_vars', 'do_image_wic', 'do_rootfs', d)
}

# /Boot fstab line if not already existing
python do_rootfs:append() {
    import os
    import re

    fstab_path = os.path.join(d.getVar('IMAGE_ROOTFS'), 'etc', 'fstab')
    label_line = r'^LABEL=boot-a\s+/boot\s+vfat'

    # Read the file if it exists
    try:
        with open(fstab_path, 'r') as f:
            lines = f.readlines()
    except FileNotFoundError:
        lines = []

    # Check if the line exists
    found = any(re.search(label_line, line) for line in lines)

    # If not found, append the line
    if not found:
        with open(fstab_path, 'a') as f:
            f.write('LABEL=boot-a  /boot  vfat  defaults  0  2\n')
}

