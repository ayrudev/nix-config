{ pkgs, ... }:
{
  programs.steam.enable = false;

  environment.systemPackages = with pkgs; [
    # Everyday
    vesktop
    spotify
    obsidian
    qbittorrent

    # Media and images
    mpv
    swayimg
    #obs-studio
    #blender

    # Games
    prismlauncher

    # Terminal
    bat
    btop
    ripgrep
    tmux
    fastfetch
    tree
    unzip
    gh
    claude-code
  ];
}
