### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## alioth (Redmi K40) MIUI kernel package

### AnyKernel setup
properties() { '
kernel.string=alioth kernel
do.devicecheck=0
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=alioth
device.name2=aliothin
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

### AnyKernel install
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=auto;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;
NO_BLOCK_DISPLAY=1;

. tools/ak3-core.sh;

if [ -f "$home/kernels/miui/Image" ]; then
  cp -f "$home/kernels/miui/Image" "$home/Image";
else
  abort "Zip 中缺少 kernels/miui/Image";
fi;
[ -f "$home/kernels/miui/dtb" ] && cp -f "$home/kernels/miui/dtb" "$home/dtb";
[ -f "$home/kernels/miui/dtbo.img" ] && cp -f "$home/kernels/miui/dtbo.img" "$home/dtbo";

split_boot;
flash_boot;
[ -f "$home/dtbo" ] && flash_generic dtbo;

ui_print "  -> alioth kernel installed. Reboot to apply.";
