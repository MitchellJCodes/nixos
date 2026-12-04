{ ... }:
{
  flake.modules.homeManager.writable-app-state = { lib, ... }:
    let
      wallpaperSource = ../../home-files/.config/wallpapers;
      lucioleSettings = ../../home-files/.config/luciole/settings.toml;
      umbrielOutputs = ../../home-files/.config/umbriel/cfg/outputs.toml;
    in
    {
      home.activation.seedWritableAppState = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        wallpaper_dir="$HOME/.config/wallpapers"
        mkdir -p "$wallpaper_dir"
        # -n preserves wallpapers already downloaded or selected by Noctalia.
        cp -rn "${wallpaperSource}/." "$wallpaper_dir/"

        mkdir -p "$HOME/.config/luciole" "$HOME/.config/umbriel/cfg"
        if [ ! -e "$HOME/.config/luciole/settings.toml" ]; then
          cp "${lucioleSettings}" "$HOME/.config/luciole/settings.toml"
        fi
        if [ ! -e "$HOME/.config/umbriel/cfg/outputs.toml" ]; then
          cp "${umbrielOutputs}" "$HOME/.config/umbriel/cfg/outputs.toml"
        fi
      '';
    };
}
