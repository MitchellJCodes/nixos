{...}: {
  flake.modules.homeManager.writable-app-state = {
    config,
    lib,
    ...
  }: let
    wallpaperSource = ../../home-files/.config/wallpapers;
    lucioleSettings = ../../home-files/.config/luciole/settings.toml;
    umbrielOutputs = ../../home-files/.config/umbriel/cfg/outputs.toml;
  in {
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
    };

    home.activation.seedWritableAppState = lib.hm.dag.entryAfter ["writeBoundary"] ''
      wallpaper_dir="${config.xdg.userDirs.pictures}/Wallpapers"
      mkdir -p "$wallpaper_dir"
      # Seed only files that don't exist yet, and make them writable
      # (store files are 0444 otherwise).
      cp -r --update=none --no-preserve=mode "${wallpaperSource}/." "$wallpaper_dir/"

      mkdir -p "$HOME/.config/luciole" "$HOME/.config/umbriel/cfg"
      if [ ! -e "$HOME/.config/luciole/settings.toml" ]; then
        cp --no-preserve=mode "${lucioleSettings}" "$HOME/.config/luciole/settings.toml"
      fi
      if [ ! -e "$HOME/.config/umbriel/cfg/outputs.toml" ]; then
        cp --no-preserve=mode "${umbrielOutputs}" "$HOME/.config/umbriel/cfg/outputs.toml"
      fi
    '';
  };
}
