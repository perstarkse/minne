{
  stdenvNoCC,
  fetchurl,
}:
let
  inherit (stdenvNoCC.hostPlatform) system;
  artifact =
    {
      x86_64-linux = {
        asset = "x86_64-unknown-linux-musl";
        hash = "sha256-2HDrSy85CHivbaHM088yHSL8tycgmEhTtL5zKuWX/Ig=";
      };
      aarch64-linux = {
        asset = "aarch64-unknown-linux-musl";
        hash = "sha256-bVbShTeobzeqPQQTGImPJe4xAMa27DMq2HPCj683viM=";
      };
    }
    .${system} or (throw "xwin prebuilt is not configured for ${system}");
in
stdenvNoCC.mkDerivation {
  pname = "xwin";
  version = "0.10.0";
  src = fetchurl {
    inherit (artifact) hash;
    url = "https://github.com/Jake-Shadle/xwin/releases/download/0.10.0/xwin-0.10.0-${artifact.asset}.tar.gz";
    curlOptsList = [ "--insecure" ];
  };

  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;

  installPhase = ''
    install -Dm755 xwin $out/bin/xwin
  '';
}
