{ ... }:
{
  flake.modules.nixos.pc = {
    # Set up Steam udev rules
    hardware.steam-hardware.enable = true;
  };
}
