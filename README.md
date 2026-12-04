# My NixOS configuration

Single repository for my laptop and desktop hosts. Using the dendritic patern, and home manager.

## Layout

- `flake.nix`: flake inputs and Dendritic bootstrap.
- `modules/`: flake-parts modules, automatically discovered by `import-tree`.
- `modules/features/`: reusable aspects. Noctalia and Nushell each define both NixOS and Home Manager modules in the same feature file.
- `modules/home-manager/`: Home Manager aspects for dotfiles and wallpaper seeding.
- `modules/hosts/`: assembles the two NixOS configurations from selected aspects.
- `hosts/`: generated hardware configuration files for each machine.
- `modules/features/`: self-contained Dendritic aspects. Each file defines its implementation directly under `flake.modules.nixos` or `flake.modules.homeManager`.
- `home-files/`: the migrated dotfiles and wallpaper source assets.

Every `.nix` file under `modules/` is a flake-parts module. Avoid putting ordinary NixOS or Home Manager modules directly in that directory; publish them through `flake.modules.<class>.<aspect>` instead.

## Home Manager and existing files

Home Manager is integrated through `home-manager.nixosModules.default`. It is evaluated and activated as part of `nixos-rebuild`; do not run a separate `home-manager switch` for this setup.

The initial configuration sets `home-manager.backupFileExtension = "hm-bak"`. If an existing file conflicts with a managed dotfile, Home Manager should preserve the existing file with the `.hm-bak` suffix. Check for pre-existing backup files before the first activation.

The dotfiles are managed individually. The entire `~/.config` directory is deliberately not symlinked. Noctalia and Nushell are cross-class Dendritic features: each feature keeps its system-level configuration beside its Home Manager user configuration. Luciole's editable `settings.toml` and the Umbriel monitor plugin's `outputs.toml` are seeded as writable files rather than symlinks.

## Noctalia: dynamic themes and writable state

The existing Noctalia V5 configuration is retained at `~/.config/noctalia/noctalia-config.toml`. Noctalia's GUI/IPC overrides live separately in `~/.local/state/noctalia/settings.toml`; that state file is not managed by Home Manager and remains writable. This is important: wallpaper selections and other runtime changes should continue to be persisted by Noctalia.

The declarative Noctalia file keeps the existing wallpaper-derived theme settings, plugins, widgets, templates, lock-screen layout, and monitor-related configuration. The old `wallpaper.last` and per-monitor wallpaper path snapshots were removed from the declarative file because those are runtime selections in current Noctalia versions. The fallback wallpaper was changed to the included `Light/26-Tahoe-Beach-Day.png` so a clean profile has a valid initial image. Existing runtime selections in `~/.local/state/noctalia/settings.toml` take precedence.

Noctalia-generated files are intentionally not Home Manager-managed:

- `~/.config/luciole/colors.toml`
- `~/.config/zellij/themes/noctalia.kdl`
- Other generated theme/template outputs such as Kitty, Helix, Ghostty, Alacritty, GTK, and Umbriel theme files.

The wallpaper assets from the old dotfiles repository are copied into `~/.config/wallpapers` by a Home Manager activation step. Luciole's editable settings and Umbriel's plugin-managed monitor output file are also seeded once into writable locations. They are copied, not symlinked. Existing files are never overwritten, so Noctalia plugins can continue downloading and managing wallpapers in that directory. If you update a bundled wallpaper in Git and want the new copy on a machine, manually replace that file in `~/.config/wallpapers`.

## Notes about preserved configuration

- The active NixOS modules from both original host configurations have been retained.
- The laptop-only NVIDIA hybrid graphics module is selected only by `laptop`.
- Optional Fish, standalone NVIDIA, ROG, and Firefox aspects are retained under `modules/features/optional/` but are not activated. The Zen Browser module has been removed and is not included.
- The original per-host hardware configuration files are retained without changing disk UUIDs or filesystem settings. Do not use one host's hardware configuration on the other machine.
- The original NixOS package/service selections are kept system-side for now. Home Manager's initial responsibility is dotfile and user-home configuration; packages can be moved to Home Manager later if desired.

## Important validation caveat

This generated tree was assembled from the uploaded repository snapshots. The environment used to create it did not have the Nix executable available, so `nix flake check`, NixOS evaluation, and builds could not be run here. Run the evaluation/build commands above on your NixOS machine before switching. Treat the first build as a test, and keep your current working generation available for rollback.

## Dendritic organization

Each feature file contains its actual module definition directly under `flake.modules.nixos` or `flake.modules.homeManager`; there is no separate shared implementation directory. Host assemblies select the aspects they need. Optional aspects live in `modules/features/optional/` and remain inactive unless explicitly added to a host. The Zen Browser module is intentionally absent.
