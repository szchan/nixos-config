# opencodex：本地网关，用 ocx 把 Codex / Claude Code 等客户端接到任意模型。
#
# CLI 用上游发布的独立可执行包；skill 只在源码仓库里，所以另锁一个源码输入。
# 两个输入按同一个发布 tag 对齐，升级时一起改 flake.nix 里的 URL / tag 和这里的 version。
{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  inherit (import ../lib.nix { inherit lib; }) link roots;

  ocx = pkgs.callPackage ./package.nix {
    version = "2.100.12";
    src = inputs.opencodex-cli;
  };
in
{
  home.packages = [
    ocx
  ];

  home.file = link {
    skills = {
      ocx = inputs.opencodex + "/skills/ocx";
    };
    roots = roots.shared;
  };
}
