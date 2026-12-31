{ ... }:
{
  flake.modules.nixos.pc = {
    # I love proprietary software. <3
    hardware.enableRedistributableFirmware = true;
  };
}
