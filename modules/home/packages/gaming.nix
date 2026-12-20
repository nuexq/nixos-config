{
  pkgs,
  self,
  inputs,
  ...
}:
{
  imports = [
    inputs.nix-crab.homeModules.default
  ];

  home.packages = with pkgs; [
    mangohud
    osu-lazer-bin
    self.packages.${pkgs.stdenv.hostPlatform.system}.sklauncher
    (r2modman.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace src-electron/electron-main.ts \
          --replace-fail \
            'webSecurity: false' \
            'webSecurity: false,
            nodeIntegration: true'
      '';
    }))
  ];

  programs = {
    nix-crab = {
      luatools.enable = true;
      slssteam.manageConfig = true;
      cloudredirect.moon.enable = true;
    };

    retroarch = {
      enable = true;
      cores = {
        genesis-plus-gx.enable = true;
      };
      settings = {
        video_driver = "vulkan";
      };
    };
  };
}
