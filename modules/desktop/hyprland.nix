{ pkgs, ... }:
{
  programs.hyprland.enable = true;

  # hyprlock needs a PAM entry to check your password
  security.pam.services.hyprlock = { };

  environment.systemPackages = with pkgs; [
    # Hypr* tools
    hyprlock
    hypridle
    hyprsunset

    # Terminal
    kitty

    # Clipboard
    wl-clipboard
    wl-clip-persist

    # Look
    bibata-cursors
    papirus-icon-theme
  ];

  # Qt apps get the wallpaper's colors from matugen. This installs qt6ct too
  qt.enable = true;
  qt.platformTheme = "qt5ct";

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Chromium/Electron apps (Spotify, Vesktop, Obsidian) run natively on Wayland
  };
}
