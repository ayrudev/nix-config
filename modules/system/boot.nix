{ pkgs, ... }:
{
  boot.loader.efi.canTouchEfiVariables = true;

  # No TPM on this laptop: skip the services that wait for one
  systemd.tpm2.enable = false;
  boot.initrd.systemd.tpm2.enable = false;

  boot.loader.limine = {
    enable = true;
    maxGenerations = 5;
    style.interface.branding = "shimo";
    style.graphicalTerminal.font.scale = "2x2";

    # Top of the menu: NixOS (Intel), then NixOS (nvidia)
    extraInstallCommands = ''
      conf=/boot/limine/limine.conf
      ${pkgs.gawk}/bin/awk -f ${./limine-menu.awk} $conf $conf > $conf.new
      ${pkgs.coreutils}/bin/mv $conf.new $conf
    '';
  };

  # Readable text on the 4K screen, from the LUKS prompt on
  console = {
    earlySetup = true;
    font = "ter-v32n";
    packages = [ pkgs.terminus_font ];
  };
}
