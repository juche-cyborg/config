{...}:
{
  imports = [
    ./../modules/default.nix
    ./hardware-configuration.nix
  ];
  networking.hostName = "btw";

  users.users.imvegan = {
    isNormalUser = true;
    description = "I'm Vegan"; #I'm vegan btw
    extraGroups = [ "networkmanager" "wheel" ];
  };

  imvegan = {
    bootvine.enable = true;
    plymouth.enable = false;
  };
}
