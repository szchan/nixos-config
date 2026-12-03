{ inputs, pkgs, ... }:
{
  home.packages = [
    inputs.orca.packages.${pkgs.stdenv.hostPlatform.system}.orca-ide
  ];
}
