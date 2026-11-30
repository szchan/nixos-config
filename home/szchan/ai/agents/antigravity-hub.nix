{ pkgs, ... }:

{
  home.packages = with pkgs; [
    antigravity-hub
  ];
}
