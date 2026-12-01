# opencodex 的 ocx CLI。
#
# 上游把 ocx、仪表盘（gui/dist）和 keyring 原生模块打进同一个发布包，二进制按
# 同目录的相对路径找这两者，所以这里保持包里的布局，只把入口链接进 bin。
# 二进制是 Bun 编译产物，只动态链接 glibc 和 libgcc，由 autoPatchelfHook 补齐。
{
  lib,
  stdenv,
  autoPatchelfHook,
  glibc,
  version,
  src,
}:

stdenv.mkDerivation {
  pname = "opencodex";
  inherit version src;

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    glibc
    stdenv.cc.cc.lib
  ];

  dontConfigure = true;
  dontBuild = true;

  # Bun 把打包好的 JS 追加在 ELF 尾部，strip 会破坏可执行文件。
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/libexec/opencodex" "$out/bin"
    cp -a ocx gui keyring "$out/libexec/opencodex/"
    ln -s ../libexec/opencodex/ocx "$out/bin/ocx"
    ln -s ocx "$out/bin/opencodex"

    runHook postInstall
  '';

  meta = {
    description = "Local gateway that routes Codex, Claude Code and other clients to any provider";
    homepage = "https://github.com/lidge-jun/opencodex";
    license = lib.licenses.mit;
    mainProgram = "ocx";
    platforms = [ "x86_64-linux" ];
  };
}
