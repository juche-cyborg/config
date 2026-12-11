{
  home-manager.users.imvegan = {
    programs.retroarch = {
      enable = true;
      settings = {
        input_audio_mute = "m";
      };
    };
  };
}
