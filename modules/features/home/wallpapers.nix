{
  flake.modules.homeManager.wallpapers = {...}: {
    home.activation.copyWallpapers = ''
      mkdir -p "$HOME/Pictures/Wallpapers"

      if [ -d "${../../../wallpapers}" ]; then
        cp -rn ${../../../wallpapers}/. "$HOME/Pictures/Wallpapers/"
      fi
    '';
  };
}
