{ ... }:
{
  flake.nixosModules.filesystems = { ... }:
  let
    btrfsOpts = [
      "compress=zstd"
      "noatime"
      "discard=async"
    ];
  in
  {
    boot.initrd.luks.devices.enc = {
      device = "/dev/disk/by-id/CHANGE_ME";
      allowDiscards = true;
    };

    fileSystems = {
      "/" = {
        device = "/dev/mapper/enc";
        fsType = "btrfs";
        options = [ "subvol=@" ] ++ btrfsOpts;
      };
      "/boot" = {
        device = "/dev/disk/by-partlabel/disk-main-ESP";
        fsType = "vfat";
        options = [ "umask=0077" ];
      };
      "/home" = {
        device = "/dev/mapper/enc";
        fsType = "btrfs";
        options = [ "subvol=@home" ] ++ btrfsOpts;
      };
      "/nix" = {
        device = "/dev/mapper/enc";
        fsType = "btrfs";
        options = [ "subvol=@nix" ] ++ btrfsOpts;
      };
      "/var/log" = {
        device = "/dev/mapper/enc";
        fsType = "btrfs";
        options = [ "subvol=@log" ] ++ btrfsOpts;
      };
      "/.snapshots" = {
        device = "/dev/mapper/enc";
        fsType = "btrfs";
        options = [ "subvol=@snapshots" ] ++ btrfsOpts;
      };
    };
  };
}