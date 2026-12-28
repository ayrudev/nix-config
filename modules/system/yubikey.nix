{ pkgs, ... }:
{
  # Smart card daemon: lets gpg talk to the YubiKey
  services.pcscd.enable = true;

  # gpg-agent also acts as ssh-agent, so SSH uses the key on the YubiKey
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    # PIN window for when miseShell isn't running
    pinentryPackage = pkgs.pinentry-gnome3;
  };

  environment.systemPackages = [ pkgs.pinentry-gnome3 ];
}
