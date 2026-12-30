{ pkgs, ... }:
{
  boot.loader.efi.canTouchEfiVariables = true;

  # Don't use the TPM, the disk is unlocked with a password
  systemd.tpm2.enable = false;
  boot.initrd.systemd.tpm2.enable = false;

  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 5;
    consoleMode = "auto";
  };

  # Readable text on the 4K screen, from the LUKS prompt on
  console = {
    earlySetup = true;
    font = "ter-v32n";
    packages = [ pkgs.terminus_font ];
  };
}
