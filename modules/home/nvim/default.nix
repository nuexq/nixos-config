{ pkgs, ... }:
{
  home.packages = with pkgs; [
    tree-sitter
    qt6.qtdeclarative # QML LSP

    typst
    tinymist # typst LSP
    typstyle # typst formatter
  ];

  programs.neovim.enable = true;
  xdg.configFile."nvim".source = ./nvim;
}
