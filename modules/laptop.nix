{ pkgs, ... }:
{
  # Firmware & microcode
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.intel.updateMicrocode = true;
  hardware.cpu.amd.updateMicrocode = true;
  services.fwupd.enable = true; # `fwupdmgr update` for ThinkPad BIOS/firmware

  hardware.graphics.enable = true;

  # Power: Plasma integrates with power-profiles-daemon (conflicts with TLP).
  services.power-profiles-daemon.enable = true;
  services.thermald.enable = true;
  services.upower.enable = true;

  # Lid / suspend behaviour
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
  };

  # Fingerprint reader (most modern ThinkPads). Enroll with `fprintd-enroll`.
  services.fprintd.enable = true;

  # TrackPoint
  hardware.trackpoint = {
    enable = true;
    emulateWheel = true;
  };

  services.fstrim.enable = true;
  zramSwap.enable = true;

  environment.systemPackages = with pkgs; [
    powertop
    acpi
    lm_sensors
    brightnessctl
  ];
}
