{ pkgs, ... }:
{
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
}
