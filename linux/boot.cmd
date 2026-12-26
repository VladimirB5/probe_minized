echo "Booting MiniZed Buildroot Linux from eMMC..."

setenv bootargs 'console=ttyPS0,115200 rdinit=/init maxcpus=1'

if mmc dev 1; then
    if fatload mmc 1:1 0x02000000 uImage &&
       fatload mmc 1:1 0x04000000 zynq-minized.dtb &&
       fatload mmc 1:1 0x08000000 rootfs.cpio.uboot; then

        echo "Starting Linux..."
        bootm 0x02000000 0x08000000 0x04000000
    fi
fi

echo "MiniZed boot failed!"
