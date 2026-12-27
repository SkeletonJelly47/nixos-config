{
  lib,
  fetchurl,
  appimageTools,
}: let
  pname = "kala-paint";
  version = "0.1.38";
  src = fetchurl {
    url = "https://cooldogstudios.com/kalapaint/downloads/KalaPaint-${version}-x86_64.AppImage";
    hash = "sha256-ynqt/as1X+TyYpiUFifqTdwavxzA5ryXO/aTWuhL/eo=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };
in
  appimageTools.wrapType2 {
    inherit pname version src;

    extraPkgs = pkgs:
      with pkgs; [
        zstd
        stdenv.cc.cc.lib
        libGL
        krb5
        brotli
        zlib
        fontconfig
        xorg.libX11
        glib
        freetype
        dbus
      ];

    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/${pname}.desktop \
        $out/share/applications/${pname}.desktop

      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/${pname}.png \
        $out/share/icons/hicolor/256x256/apps/${pname}.png
    '';

    meta = {
      description = "Built by artists for artists";
      homepage = "https://kalapaint.app/index.php";
      downloadPage = "https://kalapaint.app/index.php?page=buy";
      license = lib.licenses.unfree;
      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
      platforms = ["x86_64-linux"];
      mainProgram = pname;
    };
  }
