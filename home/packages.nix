{ pkgs, lib, inputs, ... }:
let
  llm = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  home.packages = with pkgs; [
  
    # AI
    alpaca
    llm.claude-code
    llm.dsh
    llm.hermes-agent
    llm.hermes-desktop
    llm.opencode
    llm.orca

    # Development - Tools
    git
    gh

    # Development - Languages
    gcc
    go
    python3
    rustup

    # Development - LSPs
    android-studio
    android-tools
    clang-tools
    gopls
    jetbrains.datagrip
    nodejs_22
    pyright
    (lib.hiPrio rust-analyzer)

    # Gaming
    faugus-launcher
    heroic
    prismlauncher

    # Shell Utilities
    age
    bat
    btop
    chafa
    eza
    fastfetch
    fetch
    ffmpeg
    ffmpegthumbnailer
    fzf
    imagemagick
    mediainfo
    nnn
    poppler-utils
    sops
    zsh-powerlevel10k

    # nnn Preview Dependencies
    catdoc
    pandoc
    w3m
     
    # Terminals
    kitty
    warp-terminal

    # Office
    obsidian
    libreoffice-qt
    qalculate-gtk
    thunderbird

    # Media
    gimp
    vlc
    (pkgs.callPackage ../pkgs/goanime.nix { buildGoModule = pkgs.buildGo127Module; })
    mpv

    # Music
    spotatui
    spotifyd
    strawberry

    # Communication
    discord
    zapzap

    # Cloud
    nextcloud-client
    rclone

    # Proton
    protonmail-desktop
    proton-pass
    proton-authenticator-bin

    # App Center
    bazaar

    # Themes
    (callPackage ../pkgs/hatter-icons.nix { })

    feather
  ];
}
