{ pkgs, ... }:
{
  programs.zsh.enable = true;

  users.users.ayru = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };
}
