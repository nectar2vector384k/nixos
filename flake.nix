{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    # nixosaas-p157.url = "git+ssh://git@gitlab.com/k8s.institute/nixosaas-p1.git?rev=957249b7c978fcd55df39f379be59ac3ca3de43c&dir=sudhanshu_atalkar/nixosaas-p1%2357";  
    nixosaas-p158.url = "git+ssh://git@gitlab.com/k8s.institute/nixosaas-p1.git?rev=1959bebc1a5de4125f96b56de90d64a29a61a503&dir=sudhanshu_atalkar/nixosaas-p1%2358";

  };

  outputs = { self, nixpkgs, nixosaas-p158, ... }: {
    nixosConfigurations.src-laptop0 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        nixosaas-p158.nixosModules.kind
        ./configuration.nix
      ];
    };
  };
}