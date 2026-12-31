{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    # NVIDIA stuff
    hardware.graphics.enable = true;
    hardware.graphics.enable32Bit = true;
    services.xserver.enable = true;
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = true;
    hardware.nvidia.branch = "new_feature";
    hardware.nvidia.modesetting.enable = true;
    boot.blacklistedKernelModules = [ "nouveau" ]; # NixOS wiki: This is done by default when using proprietary drivers
    hardware.graphics.extraPackages = with pkgs; [
      libglvnd
    ];
  };
}
