{ pkgs, ... }:
{
  services.flatpak.enable = true;
  system.activationScripts.flathub = {
    text = ''
      ${pkgs.flatpak}/bin/flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo || true
      # Obsidian from Flathub: the nixpkgs build runs on a newer Electron and crashes on start (frame.origin bug)
      ${pkgs.flatpak}/bin/flatpak install --system --noninteractive flathub md.obsidian.Obsidian || true
      ${pkgs.flatpak}/bin/flatpak install --system --noninteractive flathub me.proton.Lumo || true
    '';
  };
}
