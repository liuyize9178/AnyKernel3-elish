### AnyKernel3 script for Xiaomi Pad 5 Pro (elish) HyperOS 4 / Android 17
### kernel-only flash: keeps the ROM's own ramdisk and dtbo untouched
properties() { '
kernel.string=Harbiu elish (SukiSU Nova)
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=elish
device.name2=enuma
device.name3=dagu
supported.versions=
supported.patchlevels=
'; } # end properties

## boot shell variables
BLOCK=boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;
NO_BLOCK_DISPLAY=1;

# import functions/variables and setup patching (DO NOT REMOVE)
. tools/ak3-core.sh;

## pick this tree's kernel and dtb
mv $home/kernels/miui/Image $home/Image;
mv $home/kernels/miui/dtb $home/dtb;
rm -rf $home/kernels;

## boot install (split+flash = replace kernel only, no ramdisk repack)
split_boot;
flash_boot;
## end boot install
