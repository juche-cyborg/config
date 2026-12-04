{pkgs, lib, ...}:
  let
    # catppuccin
    packageCatppuccin = [(
      pkgs.catppuccin-plymouth.override { 
        variant = "mocha"; 
      })
    ];
    themeCatppuccin = "catppuccin-mocha";

    #bgrt
    themeBgrt = "bgrt";
    packageBgrt = lib.mkOverride 1501 ""; # sets an empty string that is lower priority than default so I don't have to redefine whatever default is.
# and i don't have to hash out anything either.
  in {
    boot.plymouth = {
      enable = true;
      theme = themeBgrt;
      themePackages = with pkgs; packageBgrt;
    };
    boot = {
      consoleLogLevel = 0;
      # initrd.verbose = false; # deprecated in 26.11
      kernelParams = [
        "quiet"
        "splash"
        "plymouth.use-simpledrm"
      ];
    };
  }


