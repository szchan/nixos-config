{ pkgs, ... }:

{
  home.packages = with pkgs; [
    grok-build
  ];
}
