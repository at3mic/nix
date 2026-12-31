{ ... }:
{
  flake.modules.nixos.pc = {
    networking.hostName = "pc"; # Define your hostname.

    # Enable networking
    networking.networkmanager.enable = true;
  };
}
