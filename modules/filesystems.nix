{ lib, btrfsOptions, ... }:
{
  btrfsOptions = [
    "compress=zstd"
    "noatime"
    "discard=async" 
  ];
  fileSystems = {
    "/" = {
      options = lib.mkForce [ "subvol=/root" "compress=zstd" "noatime" ];
    };
    "/home" = {
      options = lib.mkForce [ "subvol=/home" "compress=zstd:3" "noatime" ];
    };
    "/nix" = {
      options = lib.mkForce [ "subvol=/nix" "compress=zstd" "noatime" ];
    };
    "/var/log" = {
      options = lib.mkForce [ "subvol=/log" "compress=zstd" "noatime" ];
    };
    "/.snapshots" = {
      options = lib.mkForce [ "subvol=/snapshots" "compress=zstd" "noatime" ];
    };
  };

  # Optional RAM swap without a dedicated subvolume (add a swapDevice entry later if you need a disk swapfile)
  zramSwap.enable = true;
}