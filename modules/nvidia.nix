{ ... }:
{
  nixpkgs.config.allowUnfree = true;

  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];
  hardware.graphics.enable = true;

  hardware.nvidia = {
    branch = "legacy_580";
    open = false;
    modesetting.enable = true;
    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
