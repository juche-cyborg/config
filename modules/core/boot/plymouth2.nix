{...}:
  let
    boot.plymouth = {
      enable = true;
      theme = themeCatppuccin;
      themePackages = with pkgs; packageCatppuccin;
    };
    boot = {
      consoleLogLevel = 0;
      initrd.verbose = false;
      kernelParams = [
        "quiet"
        "splash"
        "plymouth.use-simpledrm"
      ];
    };
  in
    # catppuccin
    packageCatppuccin = [(
      catppuccin-plymouth.override { 
        variant = "mocha"; 
      })
    ];
    themeCatppuccin = "catppuccin-mocha";

    #bgrt
    themeBgrt = "bgrt";
    packageBgrt = "breeze";

