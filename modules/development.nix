{ pkgs, ... }:
{
  programs.git.enable = true;
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
  programs.nix-ld.enable = true; # run unpatched binaries (language servers, npm/pip wheels)
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
  };

  documentation.dev.enable = true;

  environment.variables.EDITOR = "vim";

  environment.systemPackages = with pkgs; [
    # AI coding agents
    claude-code
    codex

    # Editors
    vim-full
    neovim

    # Version control
    git
    git-lfs
    gh
    lazygit
    delta

    # Build tooling / C & C++
    gcc
    clang-tools
    gnumake
    cmake
    ninja
    meson
    pkg-config
    autoconf
    automake
    libtool
    gdb
    lldb
    valgrind
    strace
    ltrace

    # Languages & package managers
    python3
    uv
    ruff
    nodejs_22
    pnpm
    bun
    go
    gopls
    rustup
    jdk21
    zig

    # Nix tooling
    nil
    nixfmt
    nix-tree
    nix-output-monitor
    nvd

    # Containers / cloud
    docker-compose
    kubectl
    k9s
    terraform

    # CLI essentials
    ripgrep
    fd
    fzf
    jq
    yq-go
    bat
    eza
    tree
    htop
    btop
    tmux
    zoxide
    tldr
    unzip
    zip
    p7zip
    file
    which
    rsync
    httpie
    sqlite
    postgresql
    shellcheck
    just
    hyperfine
    man-pages
    man-pages-posix
  ];
}
