{
  flake.modules.homeManager.wallpapers = {...}: {
    home.activation.copyWallpapers = ''
      mkdir -p "$HOME/Pictures/Wallpapers"

      if [ -d "${../../home-files/.config/wallpapers}" ]; then
        cp -rn ${../../home-files/.config/wallpapers}/. "$HOME/Pictures/Wallpapers/"
      fi
    '';
  };
}
