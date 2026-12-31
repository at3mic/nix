{ ... }:
{
  flake.modules.nixos.pc = {
    # Automatic updates
    system.autoUpgrade = {
      enable = true;
      flake = "/etc/nixos";
      dates = "00:00";
      persistent = true;
      allowReboot = false;
    };
  };
}
