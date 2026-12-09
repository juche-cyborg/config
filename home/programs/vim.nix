{
  home-manager.users.imvegan = {
    programs.vim = {
      enable = true;
      #  plugins = with pkgs.vimPlugins; [ ];
      #  settings = { };
      extraConfig = ''
        set autoindent
      '';
    };
  };
}
