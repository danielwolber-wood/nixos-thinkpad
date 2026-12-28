{ pkgs, ... }:
{
  # GNOME on Wayland
  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.xserver.xkb.layout = "us";

  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    epiphany
    geary
  ];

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
    gnome-tweaks
    gnomeExtensions.appindicator
    wl-clipboard
    xclip
    obsidian
    vlc
  ];
}
