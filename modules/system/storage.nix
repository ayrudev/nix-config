{ ... }:
{
  # btrfs subvolumes (the devices themselves are in hardware-configuration.nix)
  fileSystems."/".options = [ "compress=zstd" "noatime" ];
  fileSystems."/home".options = [ "compress=zstd" "noatime" ];
  fileSystems."/nix".options = [ "compress=zstd" "noatime" ];

  swapDevices = [ { device = "/swap/swapfile"; } ];

  # Hibernation writes RAM into the swapfile, inside the LUKS volume.
  # The offset changes if the swapfile is ever recreated:
  #   sudo btrfs inspect-internal map-swapfile -r /swap/swapfile
  boot.resumeDevice = "/dev/mapper/cryptroot";
  boot.kernelParams = [ "resume_offset=533760" ];
}
