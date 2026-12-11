{lib,config,...}:
{
  #turn off suspend for lid close
  services = {
    displayManager.gdm.autoSuspend = false;
    autosuspend.enable = false;
    logind.settings.Login = {
      HandleLidSwitchDocked = "ignore";
      HandleLidSwitchExternalPower = "ignore";
      HandleLidSwitch = "ignore";
      HandleHibernateKey = "ignore";
      HandleSuspendKey = "ignore";
      SuspendKeyIgnoreInhibited = "yes";
      HibernateKeyIgnoreInhibited = "yes";
    };
  };

  #Disable suspend because gnome overrides the above settings for the suspension key
  systemd = {
    targets = {
      sleep.enable = false;
      suspend.enable = false;
      hibernate.enable = false;
      hybrid-sleep.enable = false;
    };
  };
};

  let
    cfg = config.imvegan.watt;
  in {
    options.imvegan.watt.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "increases battery life";
    };

    config = lib.mkIf cfg.enable {
      services = {
        watt.enable = true;
        power-profiles-daemon.enable = false;
      };
    };
  }
