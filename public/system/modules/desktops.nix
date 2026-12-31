{ inputs, config, pkgs, ... }:

{
  programs = {
    # DMS Shell
    dux-shell = {
      enable = true;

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
  };

  environment = {
    systemPackages = with pkgs; [
      xwayland-satellite
    ];
  };
}
