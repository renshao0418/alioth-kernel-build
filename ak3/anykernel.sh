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
# 尊重启动器（如 KernelFlasher）通过环境传入的 BLOCK，避免覆盖成宿主看不到的节点
[ "$BLOCK" ] || BLOCK="$BOOTIMAGE";
[ "$BLOCK" ] || BLOCK=/dev/block/bootdevice/by-name/boot;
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

# 部分启动器（如 KernelFlasher）看不到 /dev/block，dtbo 探测会直接 abort，
# 这里先确认节点存在再刷，否则跳过并提示单独刷 dtbo.img
if [ -f "$home/dtbo" ]; then
  dtbo_dev="";
  for p in /dev/block/bootdevice/by-name/dtbo /dev/block/by-name/dtbo \
           /dev/block/platform/*/by-name/dtbo /dev/block/platform/*/*/by-name/dtbo; do
    if [ -e "$p" ]; then dtbo_dev=$p; break; fi;
  done;
  if [ "$dtbo_dev" ]; then
    flash_generic dtbo;
  else
    ui_print " " "  - dtbo 分区不可见，已跳过 dtbo（请用刷机工具单独刷 dtbo.img）";
  fi;
fi;

ui_print "  -> alioth kernel installed. Reboot to apply.";
