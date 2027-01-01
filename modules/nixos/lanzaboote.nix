{ ... }:
{
  flake.nixosModules.lanzaboote = { lib, ... }:
  {
    boot = {
      loader.systemd-boot.enable = lib.mkForce false;
      lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
        autoGenerateKeys.enable = true;
        autoEnrollKeys = {
          enable = true;
          includeMicrosoftKeys = true;
          autoReboot = true;
        };
      };
    };
  };
}
  