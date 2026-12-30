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

  # Boot animation, also for the disk password
  boot.plymouth.enable = true;

  # Start the Intel driver early, so the animation can use the 4K screen sooner
  boot.initrd.kernelModules = [ "i915" ];

  # Hide the text that would show up over it
  boot.kernelParams = [ "quiet" ];
  boot.consoleLogLevel = 3;

  # Readable text on the 4K screen, from the LUKS prompt on
  console = {
    earlySetup = true;
    font = "ter-v32n";
    packages = [ pkgs.terminus_font ];
  };
}
