{ lib, config, ... }:
{
  # watt
  options.imvegan.watt.enable = lib.mkOption {
    type = lib.types.bool;
    default = true;
    description = "increases battery life";
  };

  config = lib.mkMerge [
    {
      # turn off suspend for lid close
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

      # Disable suspend because gnome overrides the above settings for the suspension key
      systemd.targets = {
        sleep.enable = false;
        suspend.enable = false;
        hibernate.enable = false;
        hybrid-sleep.enable = false;
      };
    }

    (lib.mkIf config.imvegan.watt.enable {
      services = {
        watt.enable = true;
        power-profiles-daemon.enable = false;
      };
    })
  ];
}
