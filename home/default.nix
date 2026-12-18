{ config, pkgs, ... }:
{
  imports = [
    ./agentcraft.nix
    ./autostart.nix
    ./dotfiles.nix
    ./git.nix
    ./java.nix
    ./lid-display.nix
    ./lid-display.nix
    ./node.nix
    ./nvim.nix
    ./packages.nix
    ./plasma.nix
    ./rust.nix
    ./spotifyd.nix
    ./ssh.nix
    ./variables.nix
    ./xdg.nix
    ./zed/default.nix
    ./zsh.nix
  ];
  home.username = "gustavo";
  home.homeDirectory = "/home/gustavo";
  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
