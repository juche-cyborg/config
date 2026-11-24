{
  programs.firefox = {
    enable = true;
    languagePacks = [ "en-US" "es-MX" ];

    preferences = {
      #"browser.aboutConfig.showWarning" = false;
      #"browser.aboutwelcome.enabled" = false;
      #"browser.ai.control.default" = "blocked";
      #"browser.ai.control.translations" = "available";
      #"browser.tabs.groups.enabled" = false;

      #"svg.context-properties.content.enabled" = true;

      #"extensions.quarantinedDomains.enabled" = false;
    };

    policies = { # see about:policies
      AIControls.Default = "blocked";
      AIControls.Translations = "available";
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      FirefoxHome = {
        Weather = false;
        TopSites = false;
        Highlights = false;
        Stories = false;
      };
      Preferences = {
        "browser.aboutConfig.showWarning" = false;
        "browser.aboutwelcome.enabled" = false;
        "browser.tabs.groups.enabled" = false;
        "svg.context-properties.content.enabled" = true;
        "extensions.quarantinedDomains.enabled" = false;
      };
      PromptForDownloadLocation = true;
      UserMessaging = {
        ExtensionRecommendations = false;
      };
    };
  };
}
