{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    fira-code
    jetbrains-mono
    font-awesome
    nerd-fonts.departure-mono
    nerd-fonts.meslo-lg
  ];

  # Monospace default for every app that asks fontconfig for "monospace" (kitty included).
  fonts.fontconfig.defaultFonts.monospace = [ "DepartureMono Nerd Font Mono" ];
}
