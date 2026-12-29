{ ... }:
{
  imports = [
    ./hardware-configuration.nix

    # System: boot, disks, hardware, and the basics
    ./modules/system/boot.nix
    ./modules/system/storage.nix
    ./modules/system/snapshots.nix
    ./modules/system/power.nix
    ./modules/system/gpu.nix
    ./modules/system/network.nix
    ./modules/system/locale.nix
    ./modules/system/nix.nix
    ./modules/system/users.nix
    ./modules/system/yubikey.nix
    ./modules/system/fingerprint.nix

    # Desktop: Hyprland, miseShell, and what they rely on
    ./modules/desktop/hyprland.nix
    ./modules/desktop/miseshell.nix
    ./modules/desktop/audio.nix
    ./modules/desktop/fonts.nix

    # Apps
    ./modules/apps/cli.nix
    ./modules/apps/neovim.nix
    ./modules/apps/gui.nix
    ./modules/apps/zen.nix
    ./modules/apps/luciole.nix

    # Services
    ./modules/services/syncthing.nix
  ];

  # Never change this after install, even when upgrading NixOS:
  # it tells modules which defaults to keep for old data (databases, etc.)
  system.stateVersion = "26.11";
}
