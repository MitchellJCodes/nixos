{inputs, ...}: let
  loginBoxSettings = {
    background_color = "surface_container";
    background_opacity = 0.88;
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

  loginBoxes = [
    {
      output = "DP-1";
      width = 2560.0;
      height = 1440.0;
      cx = 1280.0;
      cy = 1258.0;
      boxWidth = 810.0;
    }
    {
      output = "DP-2";
      width = 1920.0;
      height = 1080.0;
      cx = 960.0;
      cy = 898.0;
      boxWidth = 810.0;
    }
    {
      output = "DP-3";
      width = 1920.0;
      height = 1080.0;
      cx = 960.0;
      cy = 943.5;
      boxWidth = 810.0;
    }
    {
      output = "HDMI-A-1";
      width = 3840.0;
      height = 2160.0;
      cx = 1920.0;
      cy = 1887.0;
      boxWidth = 810.0;
    }
    {
      output = "WL-1";
      width = 1600.0;
      height = 1000.0;
      cx = 800.0;
      cy = 818.1820068359375;
      boxWidth = 720.0;
    }
    {
      output = "eDP-1";
      width = 1600.0;
      height = 1000.0;
      cx = 800.4686279296875;
      cy = 888.4723510742188;
      boxWidth = 720.0;
    }
    {
      output = "eDP-2";
      width = 1600.0;
      height = 1000.0;
      cx = 800.4690551757812;
      cy = 888.471923828125;
      boxWidth = 720.0;
    }
    {
      output = "winit";
      width = 2502.0;
      height = 1488.0;
      cx = 1251.0;
      cy = 1307.6964111328125;
      boxWidth = 810.0;
    }
  ];

  loginBoxWidgets = builtins.listToAttrs (map (w: {
      name = "lockscreen-login-box@${w.output}";
      value = {
        box_height = 196.0;
        box_width = w.boxWidth;
        cx = w.cx;
        cy = w.cy;
        output = w.output;
        placement_height = w.height;
        placement_width = w.width;
        rotation = 0.0;
        type = "login_box";
        settings = loginBoxSettings;
      };
    })
    loginBoxes);

  clockWidgets = {
    "lockscreen-widget-0000000000000001" = {
      box_height = 576.0;
      box_width = 1152.0;
      cx = 800.0;
      cy = 410.0279846191406;
      output = "eDP-2";
      placement_height = 1000.0;
      placement_width = 1600.0;
      rotation = -0.0;
      type = "clock";
      settings = {
        background = false;
        clock_style = "digital";
        font_family = "";
      };
    };

    "lockscreen-widget-0000000000000002" = {
      box_height = 768.0;
      box_width = 1280.0;
      cx = 1920.0;
      cy = 984.0;
      output = "HDMI-A-1";
      placement_height = 2160.0;
      placement_width = 3840.0;
      rotation = -0.0;
      type = "clock";
      settings = {
        background = false;
        clock_style = "digital";
      };
    };

    "lockscreen-widget-0000000000000003" = {
      box_height = 560.0;
      box_width = 1136.0;
      cx = 800.4689331054688;
      cy = 417.9174499511719;
      output = "eDP-1";
      placement_height = 1000.0;
      placement_width = 1600.0;
      rotation = 0.0;
      type = "clock";
      settings.background = false;
    };

    "lockscreen-widget-0000000000000004" = {
      box_height = 448.0;
      box_width = 1280.0;
      cx = 960.0;
      cy = 508.0000305175781;
      output = "DP-3";
      placement_height = 1080.0;
      placement_width = 1920.0;
      rotation = 0.0;
      type = "clock";
      settings.background = false;
    };
  };
in {
  flake.modules.homeManager.noctalia = {...}: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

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
            "bar_2"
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
            "bar"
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
          widget = {};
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

        lockscreen_widgets = {
          enabled = true;
          schema_version = 2;

          widget_order = [
            "lockscreen-login-box@DP-1"
            "lockscreen-login-box@DP-3"
            "lockscreen-login-box@winit"
            "lockscreen-login-box@WL-1"
            "lockscreen-login-box@HDMI-A-1"
            "lockscreen-login-box@eDP-1"
            "lockscreen-login-box@eDP-2"
            "lockscreen-widget-0000000000000001"
            "lockscreen-widget-0000000000000002"
            "lockscreen-widget-0000000000000003"
            "lockscreen-widget-0000000000000004"
            "lockscreen-login-box@DP-2"
          ];

          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };

          widget = loginBoxWidgets // clockWidgets;
        };

        nightlight.enabled = true;

        notification = {
          background_opacity = 0.5999999865889549;
          colorize_icons = false;
        };

        osd.background_opacity = 0.5999999865889549;

        plugin_settings = {
          "crian/screenshot-menu".panel_layer = "overlay";

          "demencia89/androidconnect".hide_when_disconnected = true;

          "muhammadessam/umbriel-monitor-control" = {
            config_path = "~/.config/umbriel/cfg/outputs.toml";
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
            outputs_path = "~/.config/umbriel/cfg/outputs.toml";
            panel_layer = "overlay";
            panel_placement = "floating";
            panel_position = "center";
          };
        };

        plugins.enabled = [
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

        shell = {
          app_icon_color = "primary";
          avatar_path = "/home/mitch/Pictures/.face.png";
          corner_radius_scale = 2.0;
          font_family = "Adwaita Sans";
          niri_overview_type_to_launch_enabled = true;
          password_style = "random";
          polkit_agent = true;
          polkit_colorize_icons = false;
          screen_time_colorize_icons = false;
          settings_window_translucent = true;
          telemetry_enabled = false;
          umbriel_audio_provider_enabled = true;
          umbriel_overview_close_on_launch_enabled = true;
          umbriel_overview_type_to_launch_enabled = true;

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

          session.actions = [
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
              action = "reboot";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "4";
              variant = "default";
            }
            {
              action = "shutdown";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "5";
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
              "niri"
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
          directory = "/home/mitch/Pictures/Wallpapers";
          directory_dark = "";
          directory_light = "";
          transition_on_startup = true;

          default.path =
            "/home/mitch/Pictures/Wallpapers/daily-wallpaper/bing-en-us-2026-12-17-r1797513028.jpg";

          last.path =
            "/home/mitch/Pictures/Wallpapers/daily-wallpaper/bing-en-us-2026-12-17-r1797513028.jpg";

          monitors = {
            DP-1.path =
              "/home/mitch/Pictures/Wallpapers/daily-wallpaper/bing-en-us-2026-12-17-r1797513028.jpg";

            DP-2.path =
              "/home/mitch/Pictures/Wallpapers/daily-wallpaper/bing-en-us-2026-12-17-r1797513028.jpg";

            DP-3.path =
              "/home/mitch/Pictures/Wallpapers/Light/daily-wallpaper/bing-en-us-2026-12-16-r1797435703.jpg";

            HDMI-A-1.path =
              "/home/mitch/Pictures/Wallpapers/Dark/daily-wallpaper/bing-en-us-2026-12-15-r1797311922.jpg";

            WL-1.path =
              "/home/mitch/.config/wallpapers/daily-wallpaper/bing-en-us-2026-11-22.jpg";

            eDP-1.path =
              "/home/mitch/Pictures/Wallpapers/Light/daily-wallpaper/bing-en-us-2026-12-06.jpg";

            eDP-2.path =
              "/home/mitch/Pictures/Wallpapers/Light/daily-wallpaper/bing-en-us-2026-12-11-r1796991473.jpg";

            winit.path =
              "/home/mitch/.config/wallpapers/daily-wallpaper/bing-en-us-2026-11-13.jpg";
          };
        };

        weather = {
          auto_locate = true;
          unit = "imperial";
        };

        widget = {
          active_window.colorize_icons = false;

          bar = {
            color = "secondary";
            icon_color = "secondary";
            type = "noctalia/umbriel-companion:bar";
          };

          bar_2.type = "demencia89/androidconnect:bar";

          battery = {
            color = "primary";
            display_mode = "graphic";
            enabled = true;
            hide_when_full = true;
            icon_color = "primary";
            show_label = false;
          };

          cat.type = "dotnetrob/cat:cat";

          cat_2 = {
            cat_color = "primary";
            cat_color_mode = "custom";
            color = "primary";
            icon_color = "primary";
            type = "dotnetrob/cat:cat";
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

          wallhaven.type = "noctalia/wallhaven:wallhaven";
          wallhaven_2.type = "noctalia/wallhaven:wallhaven";

          workspaces = {
            colorize_icons = false;
            show_labels = false;
          };
        };
      };
    };
  };
}
