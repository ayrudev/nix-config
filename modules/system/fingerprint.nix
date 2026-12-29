{ config, pkgs, ... }:
let
  # The normal libfprint can't recognize fingers well on the XPS 9560's small sensor
  # (Validity VFS7552). These patches fix its driver and add SIGFM, a matcher that can.
  # From ~/Projects/libfprint-vfs7552, without its test pictures of a real finger.
  # They're made for one version. If they stop applying after an update, make them again
  libfprint = pkgs.libfprint.overrideAttrs (old: {
    pname = "libfprint-vfs7552";
    patches = (old.patches or [ ]) ++ [
      ./libfprint-vfs7552/0001-sigfm.patch
      ./libfprint-vfs7552/0002-gallery-equality.patch
      ./libfprint-vfs7552/0003-vfs7552.patch
    ];
    buildInputs = old.buildInputs ++ [ pkgs.opencv ];
    # vfs7552 needs those pictures, and egis_etu905 (another sensor) fails at random
    installCheckPhase = ''
      runHook preInstallCheck
      tests=$(meson test --list 2>/dev/null | sed -n 's/.*libfprint:\([^ ]*\)$/\1/p' | grep -vxE 'vfs7552|egis_etu905')
      [ $(echo "$tests" | wc -l) -gt 100 ]
      meson test --no-rebuild --print-errorlogs $tests
      runHook postInstallCheck
    '';
  });
in
{
  # enablePam would let a finger log you in everywhere, also for sudo
  services.fprintd.enable = true;
  services.fprintd.enablePam = false;
  services.fprintd.package = pkgs.fprintd.override { inherit libfprint; };

  # Only for miseShell's lock screen, see lock/LockScreen.qml
  security.pam.services.miseshell-fingerprint.text = ''
    auth    required ${config.services.fprintd.package}/lib/security/pam_fprintd.so max-tries=-1 timeout=-1
    account required ${pkgs.linux-pam}/lib/security/pam_permit.so
  '';

  # The reader can get stuck after sleep
  systemd.services.fprintd-resume = {
    description = "Restart the fingerprint reader after sleep";
    after = [ "systemd-suspend.service" "systemd-hibernate.service" "systemd-suspend-then-hibernate.service" ];
    wantedBy = [ "systemd-suspend.service" "systemd-hibernate.service" "systemd-suspend-then-hibernate.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${config.systemd.package}/bin/systemctl --no-block try-restart fprintd.service";
    };
  };
}
