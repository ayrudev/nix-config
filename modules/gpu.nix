{ config, lib, ... }:
let
  # True in the default system, false in the NVIDIA entry
  intelOnly = config.specialisation != { };
in
{
  nixpkgs.config.allowUnfree = true;
  hardware.graphics.enable = true;

  # Default: no NVIDIA driver, and the card turned off
  boot.blacklistedKernelModules = lib.mkIf intelOnly [
    "nouveau" "nvidia" "nvidia_drm" "nvidia_modeset" "nvidia_uvm"
  ];
  services.udev.extraRules = lib.mkIf intelOnly ''
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{power/control}="auto", ATTR{remove}="1"
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", ATTR{power/control}="auto", ATTR{remove}="1"
  '';

  # Second boot entry, with NVIDIA
  specialisation.nvidia.configuration = {
    imports = [ ./nvidia.nix ];
    system.nixos.tags = [ "nvidia" ];
  };
}
