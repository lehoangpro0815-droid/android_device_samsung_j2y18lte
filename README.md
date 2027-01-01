# Samsung Galaxy J2 Pro 2018 (j2y18lte) - Android 12 arm64

LineageOS 19.1 / Android 12 arm64 device tree for the Galaxy J2 Pro 2018
(SM-J250F/G, MSM8917).

- Kernel: `lehoangpro0815-droid/Pryo` (3.18.140, `j2y18lte_defconfig`, arm64)
- Vendor base: Xiaomi Mi8937/mithorium arm64 common tree + 64-bit Mi8917 vendor
  blobs (same MSM8917 SoC), adapted for j2y18lte
- Partition layout: A-only, legacy separate partitions (no A/B, no dynamic
  super); `system` + `vendor` (p49) + `boot` + `recovery` + `cache` + `userdata`

## Build

The `Build LineageOS 19.1 arm64 vendor (j2y18lte, 64-bit Mi8917 blobs)` GitHub
Actions workflow syncs LineageOS 19.1 and builds `vendorimage` (which also
builds the arm64 kernel/modules). The resulting `vendor.img` is uploaded as
the `los19-arm64-vendor` artifact.

## Vendor partition (p49) repartition

The J2 Pro has no stock vendor partition. Vendor is created as GPT partition 49
by shrinking userdata (p48). This is destructive: back up EFS, boot, system and
your data first.

1. Boot the phone into TWRP (3.7.x, twrp-11 tree).
   Alternatively, flash `repartition.zip` (or the combined
   `repartition-vendor.zip`) from the GitHub release in TWRP.  The flashable
   zips include static ARM `gpt_vendor`, `e2fsck` and `resize2fs`, so TWRP
   does not need any partition or filesystem tools installed.
2. From the PC:
   ```sh
   ADB_SERIAL=<serial> ./scripts/make_vendor_partition.sh
   ```
   The script backs up the GPT to `gpt-backup/`, shrinks the userdata ext4 to
   9.77 GiB, rewrites GPT with p48 userdata + p49 vendor (512 MiB), then reboots
   to recovery.
3. TWRP must know about the new vendor partition. Apply the TWRP patch:
   ```sh
   cd device/samsung/j2y18lte   # msm8917-dev ... twrp-11 branch
   git apply <this-repo>/twrp/0001-j2y18lte-add-vendor-partition.patch
   ```
   and rebuild/install TWRP. The patch adds `/vendor` and `/vendor_image` to
   `recovery/root/etc/recovery.fstab` and the vendor partition size to
   `BoardConfig.mk`.

## Flash

- `vendor.img` from the workflow artifact -> vendor partition (p49)
- Android 12 arm64 GSI -> system partition
- Boot image: built from the arm64 3.18 kernel + Android 12 ramdisk, packed as
  Samsung legacy QCDT boot image.

## Status

- `vendor.img` arm64 builds successfully.
- Display/touch use the J2 kernel drivers (EA8061S panel, IST3038H touch) with
  the Xiaomi 64-bit display HAL; J2 audio/Wi-Fi configs still need porting.
- Camera/sensors/RIL use available 64-bit Xiaomi HALs (J2-specific 64-bit
  camera blobs do not exist).
