{ ... }:
{
  flake.modules.nixos.retro-gaming =
    { pkgs, ... }:

    {
      environment.systemPackages = with pkgs; [
        (retroarch.withCores (
          cores: with cores; [
            nestopia # NES / Famicom
            snes9x # SNES / Super Famicom
            genesis-plus-gx # Sega Genesis / Mega Drive, Master System, Game Gear
            gambatte # Game Boy / Game boy Color
            mupen64plus # Nintendo 64
            beetle-psx-hw # PlayStation 1
            melonds # Nintendo DS
          ]
        ))

        # Front-end
        es-de

        # Standalone emulators
        dolphin-emu # GameCube / Wii
        pcsx2 # PlayStation 2
        mgba # Game Boy Advance
        flycast # Dreamcast / Naomi / Atomiswave
        mame # Arcade and multi-system preservation
        ares # Accuracy-focused multi-system emulator
        scummvm # Classic adventure games
        dosbox-staging # DOS games
      ];
    };
}
