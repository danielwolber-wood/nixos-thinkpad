{
  pkgs,
  username,
  hostname,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/desktop.nix
    ../../modules/laptop.nix
    ../../modules/networking.nix
    ../../modules/development.nix
    ../../modules/virtualisation.nix
  ];

  # ---------------------------------------------------------------- boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # ---------------------------------------------------------------- locale
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  # ---------------------------------------------------------------- users
  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "docker"
      "libvirtd"
      "dialout"
    ];
    shell = pkgs.zsh;
    # Set a password after first boot with `passwd`, or uncomment:
    # initialPassword = "changeme";
  };
  programs.zsh.enable = true;
  security.sudo.wheelNeedsPassword = true;

  # ---------------------------------------------------------------- nix
  nixpkgs.config.allowUnfree = true; # claude-code, vscode, etc.

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      trusted-users = [
        "root"
        "@wheel"
      ];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  networking.hostName = hostname;

  # Do not change after install unless you have read the release notes.
  system.stateVersion = "25.11";
}
