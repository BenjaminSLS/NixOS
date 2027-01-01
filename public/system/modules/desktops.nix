{ config, pkgs, dms, ... }:

{
  programs = {
    # DMS Shell
    dux-shell = {
      enable = true;
      package = dms.packages.${pkgs.stdenv.hostPlatform.system}.default;

      excludePackages = [ pkgs.quickshell ];

      systemd = {
        enable = true;             # Systemd service for auto-start
        restartIfChanged = true;   # Auto-restart dms.service when dms-shell changes
      };
    }; 

    # Niri WM
    niri.enable = true;
  };

  # System services.
  services = {
    displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri";
    };

    power-profiles-daemon.enable = true;
    upower.enable = true;
    udisks2.enable = true;
  };

  environment = {
    systemPackages = with pkgs; [
      xwayland-satellite
    ];
  };
}
