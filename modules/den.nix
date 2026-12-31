{
  inputs,
  den,
  ...
}: {
  imports = [inputs.den.flakeModule];

  den.hosts.x86_64-linux = {
    desktop-nixos-btw.users.mitch.classes = ["user" "homeManager"];
    laptop-nixos-btw.users.mitch.classes = ["user" "homeManager"];
  };

  den.aspects.desktop-nixos-btw = {
    includes = with den.aspects; [
      primary-user
      boot
      networking-amd
      audio
      graphics
      greeter
      umbriel
      bash
      nushell
      cardwired
      android-connect
      fonts
      gaming
      retro-gaming
      virt-manager
      howdy
      services
      desktop-swap
      gpu-screen-recorder
      kdeconnect
    ];

    nixos = {
      imports = [./hosts/desktop/_hardware-configuration.nix];
      system.stateVersion = "26.05";
      my.primaryUser = "mitch";
    };
  };

  den.aspects.laptop-nixos-btw = {
    includes = with den.aspects; [
      primary-user
      boot
      networking-nvidia-laptop
      audio
      graphics
      greeter
      umbriel
      bash
      nushell
      cardwired
      android-connect
      fonts
      gaming
      retro-gaming
      virt-manager
      howdy
      services
      laptop-swap
      laptop-nvidia
      gpu-screen-recorder
      kdeconnect
    ];

    nixos = {
      imports = [./hosts/laptop/_hardware-configuration.nix];
      system.stateVersion = "26.05";
      my.primaryUser = "mitch";
    };
  };
}
