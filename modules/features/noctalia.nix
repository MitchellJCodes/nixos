{...}: {
  flake.modules.homeManager.noctalia = {pkgs, ...}: {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      settings = {
        audio = {
          colorize_icons = false;
          enable_sounds = false;
        };

        bar.default = {
          background_opacity = 0.5999999865889549;
          capsule_group = [];
          end = [
            "tray"
            "android-connect"
            "notifications"
            "volume"
            "brightness"
            "battery"
            "control-center"
          ];
          margin_edge = 0;
          margin_ends = 0;
          radius = 20;
          radius_top_left = 0;
          radius_top_right = 0;
          start = [
            "workspaces"
            "umbriel-companion"
            "ribbon"
          ];
        };

        brightness = {
          enable_ddcutil = true;
          minimum_brightness = 0.009999999776482582;
          sync_all_monitors = true;
        };

        config = {};

        desktop_widgets = {
          schema_version = 1;
          widget_order = [];
          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };
        };

        dock = {
          background_opacity = 0.5999999865889549;
          border_width = 1.0;
          colorize_icons = false;
          enabled = true;
          launcher_position = "start";
          margin_edge = 10;
          pinned = [
            "librewolf"
            "thunderbird"
            "com.mitchellh.ghostty"
            "startcenter"
            "dev.noctalia.luciole"
            "steam"
          ];
          radius = 20;
          reserve_space = false;
          smart_auto_hide = true;
        };

        idle = {
          behavior_order = [
            "lock"
            "screen-off"
            "suspend"
          ];

          behavior = {
            lock = {
              action = "lock";
              enabled = true;
              timeout = 600;
            };

            screen-off = {
              action = "screen_off";
              enabled = true;
              timeout = 660;
            };

            suspend = {
              action = "suspend";
              enabled = true;
              lock_before_suspend = true;
              timeout = 900;
            };
          };
        };

        location.auto_locate = true;

        lockscreen = {
          allow_empty_password = true;
          blur_intensity = 0.7999999821186066;
          transition_duration = 600;
        };

        loginBoxSettings = {
          background_color = "surface_container";
          background_opacity = 0.80;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = true;
          show_media_controls = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = true;
          show_weather = true;
        };

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        notification = {
          background_opacity = 0.5999999865889549;
          colorize_icons = false;
        };

        osd.background_opacity = 0.5999999865889549;

        plugin_settings = {
          "crian/screenshot-menu".panel_layer = "overlay";

          "demencia89/androidconnect".hide_when_disconnected = true;

          "muhammadessam/umbriel-monitor-control" = {
            panel_layer = "overlay";
          };

          "noctalia/screen_recorder" = {
            audio_source = "both";
            video_codec = "av1";
          };

          "noctalia/wallhaven".download_dir = "/home/mitch/.config/wallpapers";

          "prponkshe/umbriel-displays" = {
            advanced_layer = "overlay";
            arrange_layer = "overlay";
            panel_layer = "overlay";
            panel_placement = "floating";
            panel_position = "center";
          };
        };

        plugins = {
          enabled = [
            "prponkshe/umbriel-displays"
            "luochen1990/niri-ribbon"
            "noctalia/umbriel-companion"
            "noctalia/wallpaper_depth"
            "noctalia/kaomoji"
            "noctalia/translator"
            "noctalia/mpvpaper"
            "crian/screenshot-menu"
            "nzlov/daily-wallpaper"
            "demencia89/androidconnect"
          ];
        };

        shell = {
          launch_apps_as_systemd_services = true;
          app_icon_color = "primary";
          avatar_path = "/home/mitch/Pictures/.face.png";
          corner_radius_scale = 2.0;
          font_family = "Adwaita Sans";
          password_style = "random";
          polkit_agent = true;
          polkit_colorize_icons = false;
          screen_time_colorize_icons = false;
          settings_window_translucent = true;
          telemetry_enabled = false;
          umbriel_audio_provider_enabled = true;
          umbriel_overview_close_on_launch_enabled = true;
          umbriel_overview_type_to_launch_enabled = false;

          greeter_sync.auto_sync = true;

          launcher = {
            category_icons_only = true;
            colorize_icons = false;
            layout = "simple";
          };

          panel = {
            open_near_click_control_center = true;
            open_near_click_launcher = true;
            session_placement = "floating";
            session_position = "center";
            transparency_mode = "glass";
          };

          screenshot = {
            annotate = true;
            confirm_region = true;
            directory = "~/Pictures/Screenshots";
            region_modifier = "super";
          };

          session = {
            grid = true;
            grid_columns = 3;

            actions = [
              {
                action = "lock";
                countdown_seconds = 0.0;
                enabled = true;
                shortcut = "1";
                variant = "default";
              }
              {
                action = "logout";
                countdown_seconds = 0.0;
                enabled = true;
                shortcut = "2";
                variant = "default";
              }
              {
                action = "lock_and_suspend";
                countdown_seconds = 0.0;
                enabled = true;
                glyph = "suspend";
                shortcut = "3";
                variant = "default";
              }
              {
                action = "command";
                countdown_seconds = 0.0;
                enabled = true;
                glyph = "hibernate";
                command = "systemctl hibernate";
                shortcut = "4";
                variant = "default";
              }
              {
                action = "reboot";
                countdown_seconds = 0.0;
                enabled = true;
                shortcut = "5";
                variant = "default";
              }
              {
                action = "shutdown";
                countdown_seconds = 0.0;
                enabled = true;
                shortcut = "6";
                variant = "destructive";
              }
            ];

            window_switcher = {
              colorize_icons = false;
              mru = true;
            };
          };

          templates.nvim-base16 = {
            input_path = "~/.config/nvim/lua/matugen-template.lua";
            output_path = "~/.config/nvim/lua/matugen.lua";
            post_hook = "pkill -SIGUSR1 nvim";
          };

          theme = {
            builtin = "Noctalia";
            community_palette = "ADW";
            custom_palette = "11-0-night-mc";
            mode = "auto";
            source = "wallpaper";
            wallpaper_scheme = "m3-content";

            templates = {
              builtin_ids = [
                "alacritty"
                "btop"
                "cava"
                "emacs"
                "foot"
                "gtk3"
                "gtk4"
                "ghostty"
                "helix"
                "kcolorscheme"
                "kitty"
                "luciole"
                "qt"
                "umbriel"
                "wezterm"
              ];

              community_ids = [
                "antigravity"
                "claude-code"
                "codex"
                "hermes"
                "opencode"
                "pi-agent"
                "feishin"
                "meiro"
                "openmeters"
                "pear-desktop"
                "ratune"
                "sidra"
                "sone"
                "sonora"
                "spotifast"
                "supersonic"
                "tauon"
                "ytm-player"
                "brave"
                "brave-origin"
                "chromium-based"
                "pywalfox"
                "qutebrowser"
                "ungoogled-chromium"
                "vivaldi"
                "zen-browser"
                "cressida"
                "discord"
                "halloy"
                "iamb"
                "karere"
                "nchat"
                "sable"
                "senpai"
                "serein"
                "slick"
                "tele"
                "telegram"
                "yapfast"
                "zapfast"
                "driftwm"
                "jay"
                "blender"
                "darktable"
                "gimp"
                "gnome-text-editor"
                "inkscape"
                "lazyvim"
                "libreoffice"
                "micro"
                "musescore"
                "neovim"
                "rawmakase"
                "rhun"
                "sublime-merge"
                "sublime-text"
                "tinkerwell"
                "vscode"
                "zed"
                "archetype-pokemmo"
                "heroiclauncher"
                "pandora-launcher"
                "prismlauncher"
                "steam"
                "wayvr"
                "fuzzel"
                "rofi"
                "velo"
                "vicinae"
                "walker"
                "yeet"
                "betterbird"
                "fastfetch"
                "flea"
                "hyprfm"
                "mailspring"
                "obs"
                "seanime"
                "sioyek"
                "siyuan"
                "speedcrunch"
                "strata"
                "stremio-enhanced"
                "thunderbird"
                "zathura"
                "cosmic"
                "dux-icons-color"
                "dux-icons-standard"
                "fcitx5"
                "gruvbox-plus-icons"
                "hyprtoolkit"
                "ibus"
                "nordend"
                "papirus-icons"
                "rummage"
                "snappy-switcher"
                "thunar"
                "whitesur-icons"
                "bat"
                "eza"
                "fzf"
                "glow"
                "herdr"
                "herdr-app"
                "konsole"
                "lazydocker"
                "lazygit"
                "lsd"
                "oh-my-posh"
                "retch"
                "rio"
                "starship"
                "superfile"
                "surgedm"
                "tmux"
                "tuios"
                "yazi"
                "zellij"
              ];
            };
          };

          wallpaper = {
            directory = "~/Pictures/Wallpapers/";
            directory_dark = "";
            directory_light = "";
            transition_on_startup = true;
          };

          weather = {
            auto_locate = true;
            unit = "imperial";
          };

          nightlight.enabled = true;

          widget = {
            active_window.colorize_icons = false;

            umbriel-companion = {
              type = "noctalia/umbriel-companion:bar";
            };

            android-connect = {
              type = "demencia89/androidconnect:bar";
            };

            battery = {
              color = "primary";
              display_mode = "graphic";
              enabled = true;
              hide_when_full = true;
              icon_color = "primary";
              show_label = false;
            };

            control-center = {
              enabled = true;
              glyph = "power";
            };

            mpvpaper.type = "noctalia/mpvpaper:mpvpaper";

            ribbon = {
              gaps = 16.0;
              hide_non_scrolling = true;
              type = "luochen1990/niri-ribbon:ribbon";
            };

            taskbar.colorize_icons = false;

            tray = {
              colorize_icons = false;
              hidden = ["GPU Screen Recorder"];
            };

            workspaces = {
              colorize_icons = false;
              show_labels = false;
            };
          };
        };
      };
    };
  };
}
