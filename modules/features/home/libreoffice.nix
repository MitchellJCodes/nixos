{...}: {
  flake.modules.homeManager.libreoffice = {pkgs, ...}: {
    programs.libreoffice = {
      enable = true;
    };
    home.packages = with pkgs; [
      hunspell
      hunspellDicts.en_US
      hyphen
      hyphenDicts.en_US
    ];
  };
}
