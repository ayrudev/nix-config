{ pkgs, ... }:
{
  programs.firefox.enable = true;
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
  ];
}
