{pkgs,...}:
{
  environment.systemPackages = with pkgs; [
    nix-search-tv
    fzf
  ];

  # take nix-search-tv and pipe it to fzf
  programs.bash.shellAliases = {
    "ns" = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
  };
}
