{lib,config,...}:
{
  options = {
    imvegan.bootvine.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "better view of startup processes";
    };
  };

  config = lib.mkIf config.imvegan.bootvine.enable {
    services.bootvine.enable = true;

    assertions = [
      {
        assertion = !config.imvegan.plymouth.enable; # assertion passes if plymouth is disabled
        message = ''
          You have set imvegan.plymouth.enable = true;
          which conflicts with imvegan.bootvine.enable = true;
        '';
      } # i really don't understand nix
    ];
  };
}
