{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./modules/laptop.nix
    ./modules/gpu.nix
    ./modules/miseshell.nix
    ./modules/hyprland.nix
    ./modules/zen.nix
  ];

  # Boot
  boot.loader.limine = {
    enable = true;
    maxGenerations = 5;
    style.interface.branding = "shimo";
    style.graphicalTerminal.font.scale = "2x2";
  };
  boot.loader.efi.canTouchEfiVariables = true;
  systemd.tpm2.enable = false;
  boot.initrd.systemd.tpm2.enable = false;

  # Disk
  fileSystems."/".options = [ "compress=zstd" "noatime" ];
  fileSystems."/home".options = [ "compress=zstd" "noatime" ];
  fileSystems."/nix".options = [ "compress=zstd" "noatime" ];
  swapDevices = [ { device = "/swap/swapfile"; } ];

  # Hibernation
  boot.resumeDevice = "/dev/mapper/cryptroot";
  boot.kernelParams = [ "resume_offset=533760" ];

  # Network and region
  networking.hostName = "shimo";
  networking.networkmanager.enable = true;
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "en_US.UTF-8";

  # Readable text on the 4K screen
  console = {
    earlySetup = true;
    font = "ter-v32n";
    packages = [ pkgs.terminus_font ];
  };

  # User
  programs.zsh.enable = true;
  users.users.ayru = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  # YubiKey
  services.pcscd.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # Programs
  environment.systemPackages = with pkgs; [
    cryptsetup
    rsync
    git
    neovim
    stow
    eza
    fzf
    fd
    zoxide
    oh-my-posh
  ];

  system.stateVersion = "26.11";
}
