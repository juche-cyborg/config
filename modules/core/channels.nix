{pkgs, ...}:
{
  nix.channel.enable = true;

  # command-not-found depends on a nix channel,
  # but you can use nix-index otherwise.
  programs = {
    command-not-found.enable = true;
#    nix-index = { # not set up yet
#      enable = true;
#    };
  };
  environment.systemPackages = with pkgs; [comma]; 
}
