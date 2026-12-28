{ pkgs, ... }:
{
  # Everything miseShell (~/.config/quickshell) calls at runtime

  # Screen recording without a permission prompt each time
  programs.gpu-screen-recorder.enable = true;

  # LocalSend
  networking.firewall.allowedTCPPorts = [ 53317 ];
  networking.firewall.allowedUDPPorts = [ 53317 ];

  environment.systemPackages = with pkgs; [
    quickshell

    # Colors and wallpaper
    matugen
    awww

    # Clipboard history, typing, screenshots
    cliphist
    wtype
    grim

    # Brightness, media, audio visualizer
    brightnessctl
    playerctl
    cava
    ffmpeg

    # Notifications, power menu
    libnotify
    hyprshutdown

    # Misc helpers
    psmisc
    glib
    openssl
    xdg-utils
    xdg-user-dirs
    (python3.withPackages (ps: [ ps.pygobject3 ]))
  ];
}
