{
  den.aspects.wallpapers.homeManager = {...}: {
    home.activation.copyWallpapers = ''
      mkdir -p "$HOME/Pictures/Wallpapers"

      if [ -d "${../../../wallpapers}" ]; then
        cp -rn ${../../../wallpapers}/. "$HOME/Pictures/Wallpapers/"
      fi
    '';
  };
}
