{ ... }:
{
  # A snapshot of /home every hour, to get back deleted files. They're in /home/.snapshots,
  # and "snapper -c home list" shows them. Not a backup, they're on the same disk
  services.snapper = {
    persistentTimer = true; # also after being off
    configs.home = {
      SUBVOLUME = "/home";
      ALLOW_USERS = [ "ayru" ];
      SYNC_ACL = "yes"; # lets that user open them

      TIMELINE_CREATE = true;
      TIMELINE_CLEANUP = true;
      TIMELINE_LIMIT_HOURLY = 6;
      TIMELINE_LIMIT_DAILY = 7;
      TIMELINE_LIMIT_WEEKLY = 4;
      TIMELINE_LIMIT_MONTHLY = 2;
      TIMELINE_LIMIT_QUARTERLY = 0;
      TIMELINE_LIMIT_YEARLY = 0;
    };
  };
}
