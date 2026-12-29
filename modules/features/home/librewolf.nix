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
    programs.librewolf = {
      enable = true;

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
      };

      profiles.default = {
        search = {
          force = true;
          default = "ddg-noai";
          privateDefault = "ddg-noai";

          order = [
            "ddg-noai"
            "nixpkgs"
            "nixos-options"
            "nixos-wiki"
            "noogle"
            "nix-software"
          ];

          engines = {
            ddg-noai = {
              name = "DuckDuckGo No AI";
              urls = [
                {
                  template = "https://noai.duckduckgo.com/";
                  params = [
                    {
                      name = "q";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              iconMapObj."16" = "https://duckduckgo.com/favicon.ico";
              definedAliases = ["@ddg"];
            };

            nixpkgs = {
              name = "nixpkgs packages";
              urls = [
                {
                  template = "https://search.nixos.org/packages";
                  params = [
                    {
                      name = "query";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
              definedAliases = ["@np"];
            };

            nixos-options = {
              name = "NixOS options";
              urls = [
                {
                  template = "https://search.nixos.org/options";
                  params = [
                    {
                      name = "query";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
              definedAliases = ["@no"];
            };

            nixos-wiki = {
              name = "NixOS Wiki";
              urls = [
                {
                  template = "https://wiki.nixos.org/w/index.php";
                  params = [
                    {
                      name = "search";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
              definedAliases = ["@nw"];
            };

            noogle = {
              name = "noogle";
              urls = [
                {
                  template = "https://noogle.dev/q";
                  params = [
                    {
                      name = "term";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              iconMapObj."16" = "https://noogle.dev/favicon.ico";
              definedAliases = ["@ng"];
            };

            nix-software = {
              name = "Nix Software";
              urls = [
                {
                  template = "https://nixsoftware.org/en/packages";
                  params = [
                    {
                      name = "search";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
              iconMapObj."16" = "https://nixsoftware.org/favicon.ico";
              definedAliases = ["@ns"];
            };
          };
        };
      };
    };

    programs.librewolf.settings = {
      "cookiebanners.service.mode.privateBrowsing" = 2;
      "cookiebanners.service.mode" = 2;
      "privacy.sanitize.sanitizeOnShutdown" = false;
      "webgl.disabled" = false;
      "webgl.enable-webgl2" = true;
      "privacy.resistFingerprinting" = false;
      "sidebar.verticalTabs" = true;
      "sidebar.expandOnHover" = true;
      "browser.tabs.inTitlebar" = 0;
      "browser.download.autohideButton" = true;
      "browser.toolbars.bookmarks.visibility" = "never";
    };

    home.packages = with pkgs; [
      # pywalfox-native
    ];
  };
}
