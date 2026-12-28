{ pkgs, username, ... }:
{
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  # ---------------------------------------------------------------- git
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      # user.name = "Your Name";
      # user.email = "you@example.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.pager = "delta";
      interactive.diffFilter = "delta --color-only";
      delta.navigate = true;
      merge.conflictStyle = "zdiff3";
    };
  };

  # ---------------------------------------------------------------- shell
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 50000;
      ignoreDups = true;
      share = true;
    };
    shellAliases = {
      ls = "eza";
      ll = "eza -lah --git";
      cat = "bat --paging=never";
      g = "git";
      lg = "lazygit";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-thinkpad#thinkpad";
      update = "nix flake update --flake ~/nixos-thinkpad && rebuild";
    };
  };

  programs.starship.enable = true;
  programs.fzf.enable = true;
  programs.zoxide.enable = true;
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # ---------------------------------------------------------------- vim
  programs.vim = {
    enable = true;
    packageConfigurable = pkgs.vim-full;
    defaultEditor = true;
    plugins = with pkgs.vimPlugins; [
      vim-sensible
      vim-surround
      vim-commentary
      vim-fugitive
      vim-gitgutter
      vim-nix
      fzf-vim
      lightline-vim
      gruvbox
    ];
    settings = {
      number = true;
      relativenumber = true;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      ignorecase = true;
      smartcase = true;
      mouse = "a";
      undofile = true;
    };
    extraConfig = ''
      syntax on
      filetype plugin indent on
      set background=dark
      silent! colorscheme gruvbox
      set clipboard=unnamedplus
      set hidden
      set incsearch hlsearch
      set scrolloff=5
      set laststatus=2 noshowmode
      let mapleader = " "
      nnoremap <leader>f :Files<CR>
      nnoremap <leader>g :Rg<CR>
      nnoremap <leader>b :Buffers<CR>
      nnoremap <Esc><Esc> :nohlsearch<CR>
    '';
  };

  # ---------------------------------------------------------------- tmux
  programs.tmux = {
    enable = true;
    mouse = true;
    keyMode = "vi";
    terminal = "tmux-256color";
    historyLimit = 50000;
    escapeTime = 10;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      AddKeysToAgent = "yes";
      ServerAliveInterval = 60;
    };
  };
  services.ssh-agent.enable = true;
}
