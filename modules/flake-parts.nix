{ inputs, ... }:
{
  imports = [
    # Adds flake.modules.<class>.<aspect>, used by the Dendritic pattern.
    inputs.flake-parts.flakeModules.modules
  ];

  systems = [ "x86_64-linux" ];
}
