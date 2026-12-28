{ pkgs, ... }:
{
  networking.networkmanager.enable = true;

  # Tailscale — run `sudo tailscale up` once after first boot.
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client";
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ 41641 ]; # tailscale direct connections
  };

  services.resolved.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  environment.systemPackages = with pkgs; [
    tailscale
    wireguard-tools
    nmap
    dig
    mtr
    tcpdump
    wget
    curl
    openssl
  ];
}
