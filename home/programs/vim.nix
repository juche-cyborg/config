{
  home-manager.users.imvegan = {
    programs.vim = {
      #  plugins = with pkgs.vimPlugins; [ ];
      #  settings = { };
      extraConfig = ''
        set autoindent
      '';
    };
  };
}
