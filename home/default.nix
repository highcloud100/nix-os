{ config, pkgs, lib, ... }:

{
  home.username = "high";
  home.homeDirectory = "/home/high";
  home.stateVersion = "25.05";
  programs.home-manager.enable = true;

  # Example Neovim setup
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    extraConfig = ''
      set number
      set cc=80
      set list
      set listchars=tab:→\ ,space:·,nbsp:␣,trail:•,eol:¶,precedes:«,extends:»
    '';

    plugins = [
      pkgs.vimPlugins.nvim-tree-lua
      {
        plugin = pkgs.vimPlugins.vim-startify;
        config = "let g:startify_change_to_vcs_root = 0";
      }
    ];
  };

  home.sessionVariables.EDITOR = "nvim";
}
