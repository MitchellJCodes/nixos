{inputs, ...}: {
  flake.modules.nixos.umbriel = {...}: {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    nix.settings = {
      extra-substituters = [
        "https://noctalia.cachix.org"
      ];

      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };

    programs.umbriel.enable = true;
  };

  flake.modules.homeManager.umbriel = {...}: {
    imports = [
      inputs.umbriel.homeModules.default
    ];
    programs.umbriel = {
      enable = true;

      settings = {
        include.optional.files = [
          "noctalia.toml"
          "outputs.toml"
        ];

        animation = {
          enabled = true;
          duration_ms = 250;
          curve = "easeout";

          windows_in = {
            enabled = true;
            curve = "spring:1,900";
            style = "popin";
            scale = 0.5;
          };

          windows_out = {
            enabled = true;
            curve = "spring:1,1400";
            style = "popin";
            scale = 0.8;
          };

          windows_move = {
            enabled = true;
            curve = "spring:1,800";
          };

          windows_resize = {
            enabled = true;
            curve = "spring:1,900";
          };

          windows_opacity = {
            enabled = true;
            curve = "spring:1,900";
          };

          workspaces = {
            style = "slide";
            enabled = true;
            curve = "spring:1,800";
          };

          overview = {
            enabled = true;
            curve = "spring:1,800";
            workspace_curve = "spring:1,1000";
          };

          scratchpad = {
            enabled = true;
            curve = "spring:1,800";
            dim = 0.8;
            blur = false;
          };

          dialogs = {
            enabled = true;
            dim = 0.3;
          };

          border = {
            enabled = true;
            curve = "spring:1,900";
          };

          dim_unfocused = {
            enabled = true;
            dim = 0.0;
          };

          layers.enabled = false;

          windows_drag = {
            physics = true;
            stiffness = 50.0;
            damping = 10.0;
            coupling = 100.0;
            pointer_response = 1.0;
            max_displacement_px = 200.0;
            settle_after_pause_s = 0.25;
          };
        };

        general = {
          autostart = [
            "noctalia"
            "foot --server"
            "systemctl --user start app-com.mitchellh.ghostty.service"
            "gsettings set org.gnome.desktop.interface icon-theme Papirus-Dark"
            "gsettings set org.gnome.desktop.interface font-name 'Adwaita Sans 12'"
            "pywalfox install"
          ];
          show_cheatsheet = false;
          xwayland_native_resolution = true;
        };

        input = {
          client_window_drag = true;
          window_drag_toggle = "none";
          mod_right_double_click = "none";
          tiled_edge_resize = true;

          keyboard.numlock_toggle = true;

          focus = {
            follows_mouse = "sloppy";
            hover_raises = false;
          };

          cursor = {
            theme = "Bibata-Modern-Ice";
            size = 24;
            follows_focus = true;
            hardware_cursor = true;
            hide_when_typing = true;
          };

          touchpad = {
            natural_scroll = true;
            disable_while_typing = true;
            accel_profile = "adaptive";
          };
        };

        layout = {
          mode = "scrolling";
          client_maximize = "edges";
          gap = 16;
          extent_presets = [0.333 0.5 0.667];

          scrolling = {
            default_extent_fraction = 0.5;
            center_underfull_strip = false;
          };
        };

        workspaces.back_and_forth = true;

        appearance = {
          prefer_no_csd = true;
          corner_radius = 20;
          border_width = 2;
          outer_border_width = 0;
          drag_opacity = 0.75;

          title_bar = {
            mode = "off";
            button_position = "left";
            title_align = "center";
            button_corner_radius = 100;
            buttons = ["maximize" "minimize" "close"];
          };

          blur = {
            enabled = true;
            passes = 3;
            radius = 3;
            noise = 0.02;
            saturation = 1.5;
          };

          shadow = {
            enabled = true;
            softness = 30;
            offset_x = 0;
            offset_y = 5;
          };
        };

        overview = {
          shortcuts = true;
          close_buttons = true;
        };

        colors.shadow = "#00000077";

        hot_corners.top_left = {
          enabled = true;
          delay_ms = 0;
          action = "overview-toggle";
        };

        environment = {
          ELECTRON_OZONE_PLATFORM_HINT = "auto";
          SDL_VIDEODRIVER = "wayland";
        };

        keybinds = {
          "Mod+Shift+Slash" = "cheatsheet-toggle";

          # Applications and session
          "Mod+Return" = {
            action = "spawn ghostty";
            repeat = false;
          };
          "Mod+E" = {
            action = "spawn luciole";
            repeat = false;
          };
          "Mod+Q" = {
            action = "window-close";
            repeat = false;
          };
          "Mod+B" = {
            action = "spawn librewolf";
            repeat = false;
          };
          "Mod+Shift+B" = {
            action = "spawn librewolf -private-window";
            repeat = false;
          };
          "Mod+Space" = {
            action = "spawn noctalia msg panel-toggle launcher";
            repeat = false;
          };
          "Mod+S" = {
            action = "spawn noctalia msg panel-toggle control-center";
            repeat = false;
          };
          "Mod+Comma" = {
            action = "spawn noctalia msg settings-toggle";
            repeat = false;
          };
          "Mod+Ctrl+B" = {
            action = "spawn noctalia msg bar-toggle";
            repeat = false;
          };
          "Mod+V" = {
            action = "spawn noctalia msg panel-toggle clipboard";
            repeat = false;
          };
          "Mod+Shift+W" = {
            action = "spawn noctalia msg panel-toggle wallpaper";
            repeat = false;
          };
          "Mod+Shift+E" = {
            action = "spawn noctalia msg panel-toggle launcher '/emo '";
            repeat = false;
          };
          "Mod+Ctrl+W" = {
            action = "spawn noctalia msg wallpaper-random";
            repeat = false;
          };
          "Mod+Ctrl+Q" = {
            action = "spawn noctalia msg panel-toggle session";
            repeat = false;
          };
          "Mod+D" = {
            action = "spawn noctalia msg panel-toggle prponkshe/umbriel-displays:panel";
            repeat = false;
          };
          "Alt+Tab" = {
            action = "spawn noctalia msg window-switcher hold";
            repeat = false;
          };

          # Media controls
          "XF86AudioRaiseVolume" = {
            action = "spawn noctalia msg volume-up";
            allow_when_inhibited = true;
          };
          "XF86AudioLowerVolume" = {
            action = "spawn noctalia msg volume-down";
            allow_when_inhibited = true;
          };
          "XF86AudioMute" = {
            action = "spawn noctalia msg volume-mute";
            allow_when_inhibited = true;
          };
          "XF86AudioPlay" = {
            action = "spawn noctalia msg media toggle";
            allow_when_inhibited = true;
          };
          "XF86AudioNext" = {
            action = "spawn noctalia msg media next";
            allow_when_inhibited = true;
          };
          "XF86AudioPrev" = {
            action = "spawn noctalia msg media previous";
            allow_when_inhibited = true;
          };
          "XF86AudioStop" = {
            action = "spawn noctalia msg media stop";
            allow_when_inhibited = true;
          };
          "XF86MonBrightnessUp" = {
            action = "spawn noctalia msg brightness-up";
            allow_when_inhibited = true;
          };
          "XF86MonBrightnessDown" = {
            action = "spawn noctalia msg brightness-down";
            allow_when_inhibited = true;
          };
          "XF86Launch4" = {
            action = "spawn noctalia msg power-cycle";
            repeat = false;
          };
          "Ctrl+Alt+Delete" = "session-quit";
          "Mod+Escape" = {
            action = "shortcuts-inhibit-toggle";
            allow_when_inhibited = true;
            repeat = false;
          };
          "Mod+Shift+P" = "dpms-off";

          # Focus and movement
          "Mod+Left" = {
            action = "window-focus-or-output-left";
            repeat = false;
          };
          "Mod+Right" = {
            action = "window-focus-or-output-right";
            repeat = false;
          };
          "Mod+Up" = {
            action = "window-focus-or-workspace-up";
            repeat = false;
          };
          "Mod+Down" = {
            action = "window-focus-or-workspace-down";
            repeat = false;
          };
          "Mod+H" = {
            action = "window-focus-or-output-left";
            repeat = false;
          };
          "Mod+L" = {
            action = "window-focus-or-output-right";
            repeat = false;
          };
          "Mod+K" = {
            action = "window-focus-or-workspace-up";
            repeat = false;
          };
          "Mod+J" = {
            action = "window-focus-or-workspace-down";
            repeat = false;
          };

          "Mod+Shift+Left" = {
            action = "window-move-or-output-left";
            repeat = false;
          };
          "Mod+Shift+Down" = {
            action = "window-move-or-workspace-down";
            repeat = false;
          };
          "Mod+Shift+Up" = {
            action = "window-move-or-workspace-up";
            repeat = false;
          };
          "Mod+Shift+Right" = {
            action = "window-move-or-output-right";
            repeat = false;
          };
          "Mod+Shift+H" = {
            action = "window-move-or-output-left";
            repeat = false;
          };
          "Mod+Shift+J" = {
            action = "window-move-or-workspace-down";
            repeat = false;
          };
          "Mod+Shift+K" = {
            action = "window-move-or-workspace-up";
            repeat = false;
          };
          "Mod+Shift+L" = {
            action = "window-move-or-output-right";
            repeat = false;
          };

          "Mod+Shift+Ctrl+Left" = {
            action = "window-move-to-output-left";
            repeat = false;
          };
          "Mod+Shift+Ctrl+Down" = {
            action = "window-move-to-output-down";
            repeat = false;
          };
          "Mod+Shift+Ctrl+Up" = {
            action = "window-move-to-output-up";
            repeat = false;
          };
          "Mod+Shift+Ctrl+Right" = {
            action = "window-move-to-output-right";
            repeat = false;
          };
          "Mod+Shift+Ctrl+H" = {
            action = "window-move-to-output-left";
            repeat = false;
          };
          "Mod+Shift+Ctrl+J" = {
            action = "window-move-to-output-down";
            repeat = false;
          };
          "Mod+Shift+Ctrl+K" = {
            action = "window-move-to-output-up";
            repeat = false;
          };
          "Mod+Shift+Ctrl+L" = {
            action = "window-move-to-output-right";
            repeat = false;
          };

          "Mod+Ctrl+Left" = {
            action = "output-focus-left";
            repeat = false;
          };
          "Mod+Ctrl+Right" = {
            action = "output-focus-right";
            repeat = false;
          };
          "Mod+Ctrl+Up" = {
            action = "workspace-previous";
            repeat = false;
          };
          "Mod+Ctrl+Down" = {
            action = "workspace-next";
            repeat = false;
          };
          "Mod+Ctrl+H" = {
            action = "output-focus-left";
            repeat = false;
          };
          "Mod+Ctrl+L" = {
            action = "output-focus-right";
            repeat = false;
          };
          "Mod+Ctrl+K" = {
            action = "workspace-previous";
            repeat = false;
          };
          "Mod+Ctrl+J" = {
            action = "workspace-next";
            repeat = false;
          };

          "Mod+Alt+Left" = {
            action = "column-focus-tab-previous";
            repeat = false;
          };
          "Mod+Alt+Right" = {
            action = "column-focus-tab-next";
            repeat = false;
          };
          "Mod+Alt+H" = {
            action = "column-focus-tab-previous";
            repeat = false;
          };
          "Mod+Alt+L" = {
            action = "column-focus-tab-next";
            repeat = false;
          };

          "Mod+Minus" = {
            action = "window-modify-primary-extent -0.1";
            repeat = false;
          };
          "Mod+Equal" = {
            action = "window-modify-primary-extent 0.1";
            repeat = false;
          };
          "Mod+Shift+Minus" = {
            action = "window-modify-secondary-extent -0.1";
            repeat = false;
          };
          "Mod+Shift+Equal" = {
            action = "window-modify-secondary-extent 0.1";
            repeat = false;
          };

          "Mod+Home" = {
            action = "column-focus-first";
            repeat = false;
          };
          "Mod+End" = {
            action = "column-focus-last";
            repeat = false;
          };
          "Mod+Ctrl+Home" = {
            action = "column-move-to-first";
            repeat = false;
          };
          "Mod+Ctrl+End" = {
            action = "column-move-to-last";
            repeat = false;
          };
          "Mod+Alt+WheelUp" = "zoom-in";
          "Mod+Alt+WheelDown" = "zoom-out";

          # Window state and layout
          "Mod+T" = {
            action = "window-toggle-floating";
            repeat = false;
          };
          "Mod+Shift+T" = {
            action = "window-focus-switch-floating";
            repeat = false;
          };
          "Mod+P" = {
            action = "window-toggle-pinned";
            repeat = false;
          };
          "Mod+M" = {
            action = "window-toggle-maximize-to-edges";
            repeat = false;
          };
          "Mod+F" = {
            action = "window-toggle-maximize";
            repeat = false;
          };
          "Mod+Shift+F" = {
            action = "window-toggle-fullscreen";
            repeat = false;
          };
          "Mod+Ctrl+F" = {
            action = "window-toggle-maximize";
            repeat = false;
          };
          "Mod+R" = {
            action = "window-cycle-primary-extent";
            repeat = false;
          };
          "Mod+Shift+R" = {
            action = "window-cycle-secondary-extent";
            repeat = false;
          };
          "Mod+Ctrl+R" = {
            action = "window-cycle-primary-extent-back";
            repeat = false;
          };
          "Mod+Ctrl+Shift+R" = {
            action = "window-cycle-secondary-extent-back";
            repeat = false;
          };
          "Mod+BracketLeft" = {
            action = "window-consume-or-expel-left";
            repeat = false;
          };
          "Mod+BracketRight" = {
            action = "window-consume-or-expel-right";
            repeat = false;
          };
          "Mod+WheelUp" = {
            action = "workspace-previous";
            cooldown_ms = 150;
          };
          "Mod+WheelDown" = {
            action = "workspace-next";
            cooldown_ms = 150;
          };
          "Mod+Ctrl+WheelUp" = "window-focus-right";
          "Mod+Ctrl+WheelDown" = "window-focus-left";
          "Mod+Shift+WheelUp" = {
            action = "window-move-or-workspace-up";
            cooldown_ms = 150;
          };
          "Mod+Shift+WheelDown" = {
            action = "window-move-or-workspace-down";
            cooldown_ms = 150;
          };
          "Mod+O" = {
            action = "overview-toggle spread";
            repeat = false;
          };
          "Mod+Tab" = {
            action = "overview-toggle";
            repeat = false;
          };
          "Mod+Shift+Space" = {
            action = "workspace-set-layout toggle";
            repeat = false;
          };
          "Mod+W" = {
            action = "column-toggle-tabbed";
            repeat = false;
          };
          "Mod+C" = {
            action = "window-center";
            repeat = false;
          };

          # Workspaces
          "Mod+1" = {
            action = "workspace-switch --index 1";
            repeat = false;
          };
          "Mod+2" = {
            action = "workspace-switch --index 2";
            repeat = false;
          };
          "Mod+3" = {
            action = "workspace-switch --index 3";
            repeat = false;
          };
          "Mod+4" = {
            action = "workspace-switch --index 4";
            repeat = false;
          };
          "Mod+5" = {
            action = "workspace-switch --index 5";
            repeat = false;
          };
          "Mod+6" = {
            action = "workspace-switch --index 6";
            repeat = false;
          };
          "Mod+7" = {
            action = "workspace-switch --index 7";
            repeat = false;
          };
          "Mod+8" = {
            action = "workspace-switch --index 8";
            repeat = false;
          };
          "Mod+9" = {
            action = "workspace-switch --index 9";
            repeat = false;
          };
          "Mod+0" = {
            action = "workspace-switch --index 10";
            repeat = false;
          };
          "Mod+Shift+1" = {
            action = "window-move-to-workspace --index 1";
            repeat = false;
          };
          "Mod+Shift+2" = {
            action = "window-move-to-workspace --index 2";
            repeat = false;
          };
          "Mod+Shift+3" = {
            action = "window-move-to-workspace --index 3";
            repeat = false;
          };
          "Mod+Shift+4" = {
            action = "window-move-to-workspace --index 4";
            repeat = false;
          };
          "Mod+Shift+5" = {
            action = "window-move-to-workspace --index 5";
            repeat = false;
          };
          "Mod+Shift+6" = {
            action = "window-move-to-workspace --index 6";
            repeat = false;
          };
          "Mod+Shift+7" = {
            action = "window-move-to-workspace --index 7";
            repeat = false;
          };
          "Mod+Shift+8" = {
            action = "window-move-to-workspace --index 8";
            repeat = false;
          };
          "Mod+Shift+9" = {
            action = "window-move-to-workspace --index 9";
            repeat = false;
          };
          "Mod+Shift+0" = {
            action = "window-move-to-workspace --index 10";
            repeat = false;
          };

          # Scratchpad
          "Mod+Shift+N" = {
            action = "window-move-to-scratchpad";
            repeat = false;
          };
          "Mod+N" = "scratchpad-toggle";
          "Mod+Ctrl+N" = {
            action = "window-restore-from-scratchpad";
            repeat = false;
          };
          "Mod+Alt+N" = "scratchpad-focus-next";

          # Screenshots
          "Print" = {
            action = "spawn noctalia msg panel-toggle crian/screenshot-menu:panel";
            repeat = false;
          };
          "F6" = {
            action = "spawn noctalia msg panel-toggle crian/screenshot-menu:panel";
            repeat = false;
          };
          "Ctrl+Shift+1" = {
            action = "spawn noctalia msg screenshot-region";
            repeat = false;
          };
          "Ctrl+Shift+2" = {
            action = "spawn noctalia msg screenshot-fullscreen pick";
            repeat = false;
          };
          "Ctrl+Shift+3" = {
            action = "spawn noctalia msg panel-toggle crian/screenshot-menu:panel";
            repeat = false;
          };
        };

        # These monitor settings were in cfg/display.toml, but that file was
        # commented out in your original config.toml include list. They are
        # intentionally not active here, preserving the original behavior.
        #
        # outputs = {
        #   "Samsung Electric Company LS27HG55x H4CL825037" = {
        #     position = [ 0 0 ];
        #     scale = 1;
        #     vrr = "fullscreen";
        #     hdr = "auto";
        #     min_workspaces = 1;
        #   };
        #   "Thermotrex Corporation TL140ADXP02-0 Unknown" = {
        #     position = [ 2560 160 ];
        #     scale = 1.6;
        #     vrr = "always";
        #     hdr = "auto";
        #     min_workspaces = 1;
        #   };
        # };

        window_rule = [
          {
            blur = true;
            blur_optimized = false;
            blur_client_requests = false;
          }
          {
            match.content_type = "game";
            tearing = true;
          }
          {
            match.layout = "stacking";
            title_bar = "on";
          }
          {
            match.app_id = "^dev.noctalia.Noctalia$";
            default_floating = true;
            default_maximize = false;
            default_floating_size_px = {
              width = 1020;
              height = 900;
            };
          }
          {
            match.app_id = "^dev.noctalia.UmbrielSharePicker$";
            default_floating = true;
            default_maximize = false;
            default_floating_size_px = {
              width = 800;
              height = 600;
            };
          }
          {
            match.title = "^(Picture-in-Picture|Picture in picture)$";
            default_floating = true;
            default_maximize = false;
            default_position = {
              x = 20;
              y = 20;
              anchor = "bottom_right";
            };
          }
          {
            match.title = "^notificationtoasts_.+_desktop";
            default_position = {
              x = 0;
              y = 0;
              anchor = "bottom_right";
            };
            default_focused = false;
            default_pinned = true;
            default_maximize = false;
          }
          {
            match.app_id = "^org.gnome.NautilusPreviewer$";
            default_floating = true;
            default_maximize = false;
          }
          {
            match.is_focused = false;
            opacity = 0.8;
          }
          {
            match.app_id = "^obs$";
            background_render = true;
          }
        ];

        layer_rule = [
          {
            match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
            blur = true;
            blur_ignore_alpha = 0.5;
            blur_popups = true;
            blur_optimized = false;
          }
        ];
      };
    };
  };
}
