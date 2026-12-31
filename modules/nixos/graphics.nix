{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    # NVIDIA stuff
    hardware.graphics.enable = true;
    hardware.graphics.enable32Bit = true;
    services.xserver.enable = true;
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = false;
    hardware.nvidia.branch = "stable";
    hardware.nvidia.modesetting.enable = true;
    hardware.graphics.extraPackages = with pkgs; [
      libglvnd
    ];
  };
}
