{...}: {
  flake.modules.homeManager.librewolf = {pkgs, ...}: let
    extension = id: {
      name = id;
      value = {
        installation_mode = "force_installed";
        private_browsing = true;
      };
    };
  in {
    programs.firefox = {
      enable = true;
      package = pkgs.librewolf;

      policies = {
        ExtensionSettings = builtins.listToAttrs [
          # uBlock Origin
          (extension "uBlock0@raymondhill.net")

          # Bitwarden
          (extension "{446900e4-71c2-419f-a6a7-df9c091e268b}")

          # Dark Reader
          (extension "addon@darkreader.org")

          # SponsorBlock
          (extension "sponsorBlocker@ajay.app")

          # Pywalfox
          (extension "pywalfox@frewacom.org")

          # Hide YouTube Shorts
          (extension "{88ebde3a-4581-4c6b-8019-2a05a9e3e938}")
        ];

        SearchEngines = {
          Default = "DuckDuckGo No AI";

          Add = [
            {
              Name = "DuckDuckGo No AI";
              URLTemplate = "https://noai.duckduckgo.com/?q={searchTerms}";
              IconURL = "https://duckduckgo.com/favicon.ico";
              Alias = "@ddg";
            }
            {
              Name = "nixpkgs packages";
              URLTemplate = "https://search.nixos.org/packages?query={searchTerms}";
              IconURL = "https://wiki.nixos.org/favicon.ico";
              Alias = "@np";
            }
            {
              Name = "NixOS options";
              URLTemplate = "https://search.nixos.org/options?query={searchTerms}";
              IconURL = "https://wiki.nixos.org/favicon.ico";
              Alias = "@no";
            }
            {
              Name = "NixOS Wiki";
              URLTemplate = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
              IconURL = "https://wiki.nixos.org/favicon.ico";
              Alias = "@nw";
            }
            {
              Name = "noogle";
              URLTemplate = "https://noogle.dev/q?term={searchTerms}";
              IconURL = "https://noogle.dev/favicon.ico";
              Alias = "@ng";
            }
            {
              Name = "Nix Software";
              URLTemplate = "https://nixsoftware.org/en/packages?search={searchTerms}";
              IconURL = "https://nixsoftware.org/favicon.ico";
              Alias = "@ns";
            }
          ];
        };

        Preferences = {
          "cookiebanners.service.mode.privateBrowsing" = 2;
          "cookiebanners.service.mode" = 2;
        };
      };
    };
    home.packages = with pkgs; [
      pywalfox-native
    ];
  };
}
