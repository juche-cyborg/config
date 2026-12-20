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

  # Disable if TPM2 disk unlock is enabled (auto-login would bypass the point of it at boot)
  services.displayManager.autoLogin = {
    enable = true;
    user = "imvegan";
  };

  imvegan = {
    bootvine.enable = true;
    plymouth.enable = false;
  };
}
