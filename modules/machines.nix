{ inputs, lib, ... }:
let
  NixosMods = [
    inputs.home-manager.nixosModules.home-manager
    inputs.sops-nix.nixosModules.sops
    inputs.lanzaboote.nixosModules.lanzaboote
    inputs.disko.nixosModules.disko
    inputs.nixos-wsl.nixosModules.default
    inputs.tsnsrv.nixosModules.default
  ];
in
{
  configurations.home."sudha@0laptop0" = {
    system = "x86_64-linux";
    module = {
      imports = [
        inputs.self.homeModules.sudha-gui
        inputs.self.homeModules.sudha-cli
      ];
    };
  };
  configurations.nixos = {
    "laptop0" = {
      system = "x86_64-linux";
      module = { ... }:
      let hostName = "laptop0"; in
      {
        networking = { inherit hostName; };
        sops.defaultSopsFile = ../secrets/${hostName}.yaml;
        sops.age.keyFile = "/etc/${hostName}.txt";
        imports = NixosMods ++ [
          # extraMods
          inputs.microvm.nixosModules.host
        ] ++ map (moduleName: inputs.self.nixosModules.${moduleName}) [
          "substituters"
          "networking"
          "workstation"
          "plasma"
          "lanzaboote"
          "ollama"
          "15ach6-nvidia"
        ];
      };
    };
  };
}