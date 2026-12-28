# TWRP device tree for the Gigaset GS170

For TWRP 3.7.0 on the `twrp-9.0` branch. The tree has been checked against the TWRP and build system source, but **no image has been built or started from it yet**.

## Build

Use Linux, or Ubuntu 22.04 in WSL2 on Windows. Keep the source inside the Linux file system, not under `/mnt/c`.

```
sudo apt install git-core gnupg flex bison build-essential zip curl zlib1g-dev libncurses5 rsync python3 unzip fontconfig
mkdir twrp && cd twrp
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-9.0
repo sync -c --no-tags --no-clone-bundle
```

Install `repo` first if you don't have it: https://source.android.com/docs/setup/download

Then get this tree and build it:

```
git clone https://github.com/notnoelchannel2/twrp_device_gigaset_gs170 device/gigaset/GS170
export ALLOW_MISSING_DEPENDENCIES=true LC_ALL=C
. build/envsetup.sh
lunch omni_GS170-eng
mka recoveryimage
```

The result is `out/target/product/GS170/recovery.img`.

If the build says the image is too large, don't raise `BOARD_RECOVERYIMAGE_PARTITION_SIZE`: 16 MB is the size on similar phones and has not been confirmed on the GS170.

## Before flashing

- The bootloader is locked. Unlocking normally erases the phone.
- Follow the [test steps](https://github.com/notnoelchannel2/android_kernel_gigaset_gs170/blob/main/TESTING.md): full backup first, then flash only `recovery`.
- The kernel in this tree is from the older S109 software. It has not been tried on a phone with S112.
- Stock Android may put its own recovery back when it starts.

## What the settings are based on

| Setting | Source |
| --- | --- |
| Kernel, load addresses, command line | Stock recovery image. The only addition is `androidboot.selinux=permissive` |
| Partitions | `recovery.fstab` in the stock recovery image |
| Picture turned by 180 degrees | `ro.sf.hwrotation=180` on the phone |
| USB start-up command | Stock `init.recovery.mt6735.rc` |
| Brightness file | Taken from the TWRP tree of the Meizu M5c, a phone with the same chip |
| 16 MB recovery partition | Assumed from a similar MT6737 phone. Step 1 of the test steps confirms it |

## Known limits

- TWRP can't unlock the phone's encrypted data. To use internal storage, choose Wipe > Format Data, which erases it.
- If the touch works upside down, add `RECOVERY_TOUCHSCREEN_FLIP_X := true` and `RECOVERY_TOUCHSCREEN_FLIP_Y := true` to `BoardConfig.mk`.
