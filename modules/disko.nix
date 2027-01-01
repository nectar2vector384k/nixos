{ ... }:
{
  flake.nixosModules.disko = { lib,config, ... }:
  let
    cfg = config.gpt_luks_btrfs.disko;
  in
  {
    options.gpt_luks_btrfs.disko = {
      device = lib.mkOption {
        type = lib.types.str;
        description = "Target disk device path (prefer /dev/disk/by-id/...).";
      };
      mountpoints = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [
          "/"
          "/home"
          "/nix"
          "/var/log"
          "/.snapshots"
        ];
        description = "Btrfs subvolume names and mountpoints inside the LUKS pool.";
      };
    };
    
    config.disko.devices.disk.main = {
      inherit (cfg) device;
      type = "disk";
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            size = "1G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [ "umask=0077" ];
            };
          };
          luks = {
            size = "100%";
            content = {
              type = "luks";
              name = "enc";
              settings = {
                allowDiscards = true;
              };
              content = {
                type = "btrfs";
                extraArgs = [ "-f" ];
                subvolumes = lib.genAttrs cfg.mountpoints (mp: {
                    mountpoint = mp;
                });
              };
            };
          };
        };
      };
    };
  };
}