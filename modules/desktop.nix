{ pkgs, ... }:
{
  # KDE Plasma 6 on Wayland (SDDM greeter also runs on Wayland)
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.displayManager.defaultSession = "plasma";
  services.xserver.xkb.layout = "us"; # also used by Wayland sessions

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
  ];

  # Electron/Chromium apps (VS Code, Obsidian, Chromium) use native Wayland
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Let GTK apps (Firefox, etc.) follow the Plasma theme
  programs.dconf.enable = true;

  # Audio (PipeWire)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  services.printing.enable = true;
  hardware.bluetooth.enable = true;

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
  ];

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    # Remote desktop / VNC clients
    tigervnc # vncviewer
    remmina # VNC, RDP, SPICE GUI client
    freerdp

    # Desktop apps
    chromium
    ghostty
    vscode
    kdePackages.kate
    kdePackages.kcalc
    kdePackages.krdc # KDE's own VNC/RDP client
    kdePackages.filelight
    kdePackages.partitionmanager
    wl-clipboard
    xclip
    obsidian
    vlc
  ];
}
