{ pkgs, ... }:

let
  # Orca (stablyai/orca), not the GNOME screen reader `pkgs.orca`.
  pname = "orca-ide";
  version = "1.4.305";
  src = pkgs.fetchurl {
    url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux.AppImage";
    sha256 = "1jy1aqsn25k6nal8icnzdihj903cwqjx0m4jhhc62fxlh2mf4b1p";
  };
  contents = pkgs.appimageTools.extractType2 { inherit pname version src; };
  orca = pkgs.appimageTools.wrapType2 {
    inherit pname version src;
    extraInstallCommands = ''
      install -Dm444 ${contents}/orca-ide.desktop $out/share/applications/orca-ide.desktop
      install -Dm444 ${contents}/orca-ide.png $out/share/icons/hicolor/512x512/apps/orca-ide.png
      substituteInPlace $out/share/applications/orca-ide.desktop --replace-fail 'Exec=AppRun' 'Exec=orca-ide'
    '';
  };
in
{
  home.packages = [ orca ];
}
