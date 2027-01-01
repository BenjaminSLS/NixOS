{ inputs, config, pkgs, dms, ... }:

{
  programs = {
    # DMS Shell
    dux-shell = {
      enable = true;
      package = inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.default;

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
