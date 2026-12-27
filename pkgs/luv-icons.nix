{ lib, stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation {
  pname = "luv-icon-theme";
  version = "0-unstable-2026-12-27";

  src = fetchFromGitHub {
    owner = "Nitrux";
    repo = "luv-icon-theme";
    rev = "3fdf2e96bf84237b74b365687e4940f6da4cee9c";
    hash = "sha256-5XuXbdajFe4xPDNWrxUp89yY2OpGKUbNKm+pvNJlAds=";
  };

  dontBuild = true;
  dontCheckForBrokenSymlinks = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons $out/share/wallpapers
    cp -r Luv $out/share/icons/
    cp -r Wallpapers/* $out/share/wallpapers/
    runHook postInstall
  '';

  meta = {
    description = "Luv icon theme from Nitrux";
    homepage = "https://github.com/Nitrux/luv-icon-theme";
    license = lib.licenses.cc-by-sa-40;
    platforms = lib.platforms.linux;
  };
}
