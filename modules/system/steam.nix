{ pkgs, inputs, ... }: {
  imports = [
    inputs.nix-gaming.nixosModules.platformOptimizations
    inputs.nix-crab.nixosModules.default
  ];

  programs = {
    gamemode.enable = true;
    steam = {
      enable = true;

      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = false;

      gamescopeSession.enable = true;

      extraCompatPackages = [ pkgs.proton-ge-bin ];

      platformOptimizations.enable = true;

      extraPackages = with pkgs; [
        libkrb5
        keyutils
      ];
    };

    gamescope = {
      enable = true;
      capSysNice = true;
      args = [
        "--rt"
        "--expose-wayland"
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    steam-art-manager
  ];

  programs.nix-crab = {
    slssteam-moon.enable = false;

    cloudredirect = {
      enable = true;
      moon.enable = true;
    };
  };
}
