{ pkgs, ... }:
{
  # Screen recording without a permission prompt each time
  programs.gpu-screen-recorder.enable = true;

  # LocalSend
  networking.firewall.allowedTCPPorts = [ 53317 ];
  networking.firewall.allowedUDPPorts = [ 53317 ];

  # PIN window for when miseShell isn't running
  programs.gnupg.agent.pinentryPackage = pkgs.pinentry-gnome3;

  environment.systemPackages = with pkgs; [
    glib
    openssl
    xdg-utils
    xdg-user-dirs
    pinentry-gnome3
  ];
}
