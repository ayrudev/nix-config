{ pkgs, ... }:
{
  # What the Neovim config uses for each language (~/.dotfiles/nvim)
  environment.systemPackages = with pkgs; [
    neovim

    # To build the treesitter parsers
    gcc
    tree-sitter

    clang-tools       # C and C++
    qt6.qtdeclarative # QML

    # Lua
    lua-language-server
    stylua

    # Python
    pyright
    ruff

    # Java
    jdt-language-server
    google-java-format
  ];
}
