{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Essentials
    git
    stow
    rsync
    cryptsetup

    # Shell
    eza
    fzf
    fd
    zoxide
    oh-my-posh
    bat
    ripgrep
    tmux

    # Utilities
    btop
    fastfetch
    tree
    unzip
    gh
    claude-code
  ];
}
