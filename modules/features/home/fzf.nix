{...}: {
  flake.modules.homeManager.fzf = {...}: {
    programs.fzf = {
      enable = true;
      historyWidget.command = "";
    };
  };
}
