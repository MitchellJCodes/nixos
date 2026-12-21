{...}: {
  flake.modules.homeManager.thunderbird = {...}: {
    programs.thunderbird = {
      enable = true;

      policies = {
        DisableTelemetry = true;
        Preferences = {
          "mail.shell.checkDefaultClient" = {
            Value = false;
            Status = "locked";
          };
        };
        ExtensionSettings = builtins.listToAttrs [
          {
            name = "uBird@celenity.dev";
            value = {
              install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/ubird/latest.xpi";
              installation_mode = "force_installed";
            };
          }
          {
            name = "addon@darkreader.org";
            value = {
              install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/darkreader/latest.xpi";
              installation_mode = "force_installed";
            };
          }
          {
            name = "pywalfox@frewacom.org";
            value = {
              install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/pywalfox/latest.xpi";
              installation_mode = "force_installed";
            };
          }
        ];
      };
    };
  };
}
