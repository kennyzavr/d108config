{ inputs, ... }:
{
  flake.modules.homeManager.librewolf = {
    # imports = [ inputs.self.modules.homeManager.stylix ];

    stylix.targets.librewolf = {
      enable = true;
      profileNames = [ "default" ];
      colorTheme.enable = true;
    };

    programs.librewolf = {
      enable = true;

      profiles.default = {
        id = 0;
        isDefault = true;
        name = "default";
        extensions.force = true;
        path = "default";
        settings = {
          "extensions.autoDisableScopes" = 0;
          "browser.tabs.closeWindowWithLastTab" = false;
          "browser.link.open_newwindow" = 1;
          "browser.link.open_newwindow.restriction" = 0;
        };
      };

      policies = {
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        ImportEnterpriseRoots = true;
        Preferences = {
          "cookiebanners.service.mode.privateBrowsing" = 2;
          "cookiebanners.service.mode" = 2;
          "privacy.donottrackheader.enabled" = true;
          "privacy.fingerprintingProtection" = true;
          "privacy.resistFingerprinting" = true;
          "privacy.trackingprotection.emailtracking.enabled" = true;
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.fingerprinting.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;
        };
        ExtensionSettings = {
          "jid1-ZAdIEUB7XOzOJw@jetpack" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/duckduckgo-for-firefox/latest.xpi";
            installation_mode = "force_installed";
          };
          "uBlock0@raymondhill.net" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            installation_mode = "force_installed";
          };

          "foxyproxy@eric.h.jung" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/foxyproxy-standard/latest.xpi";
            installation_mode = "force_installed";
          };

          "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/vimium-ff/latest.xpi";
            installation_mode = "force_installed";
          };
        };
      };
    };
  };
}
