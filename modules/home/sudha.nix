{ ... }:
{
  flake.homeModules.sudha = { pkgs, lib, ... }: {
    nixpkgs.config.allowUnfree = true;
    home.username = "sudha";
    home.homeDirectory = "/home/sudha";
    home.stateVersion = "26.05";
    programs.home-manager.enable = true;
    xdg.enable = true;
    home.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
    home.packages = with pkgs; [
      tree
      telegram-desktop
      libreoffice
      platformio
      uv
      zed-editor
      brave
      android-tools
      minicom
      texstudio
      miktex
      proton-pass
      proton-authenticator
      proton-vpn
      kiwix
      discord
      tree
      platformio
      uv
      android-tools
      minicom
      miktex
      devenv
    ];
    programs.git = {
          enable = true;
          settings.user.name = "0xnryn";
          settings.user.email = "0xnryn@proton.me";
        };
    home.file.".config/BraveSoftware/Brave-Browser/NativeMessagingHosts/org.kde.plasma.browser_integration.json".source = 
    "${pkgs.kdePackages.plasma-browser-integration}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
  };
}