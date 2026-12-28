{ pkgs, ... }:
{
  programs.hyprland.enable = true;
  programs.firefox.enable = true;

  # Until we install the NVIDIA driver
  boot.blacklistedKernelModules = [ "nouveau" ];

  # Sound
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  security.pam.services.hyprlock = { };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    fira-code
    nerd-fonts.fira-code
  ];

  environment.systemPackages = with pkgs; [
    kitty
    quickshell
    matugen
    awww
    hyprlock
    hyprsunset
    hyprshutdown
    wl-clipboard
    wl-clip-persist
    cliphist
    wtype
    grim
    brightnessctl
    playerctl
    cava
    ffmpeg
    libnotify
    psmisc
    bibata-cursors
    papirus-icon-theme
    (python3.withPackages (ps: [ ps.pygobject3 ]))
  ];
}
