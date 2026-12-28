{ ... }:
{
  # Closing the lid sleeps, then hibernates after 30 minutes
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend-then-hibernate";
    HandleLidSwitchExternalPower = "suspend-then-hibernate";
    HandleLidSwitchDocked = "suspend-then-hibernate";
  };
  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "30min";
    HibernateOnACPower = true;
  };

  # Battery
  services.tlp = {
    enable = true;
    pd.enable = true;
    settings = {
      START_CHARGE_THRESH_BAT0 = 80;
      STOP_CHARGE_THRESH_BAT0 = 90;
      USB_ALLOWLIST = "04f3:24a0";
    };
  };

  # Battery level for programs that ask over D-Bus (miseShell's bar)
  services.upower.enable = true;
}
