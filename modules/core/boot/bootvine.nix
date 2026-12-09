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
  };
}
