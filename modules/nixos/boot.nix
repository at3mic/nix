{ inputs, ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    # Use the GRUB EFI boot loader.
    boot.loader.efi.efiSysMountPoint = "/boot";
    boot.loader.efi.canTouchEfiVariables = false;

    boot.loader.grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      efiInstallAsRemovable = true; # I have an MSI motherboard...
      useOSProber = true;
    };

    # Use CachyOS kernel.
    boot.kernelPackages = inputs.cachy-kernel.legacyPackages.${pkgs.system}.linuxPackages-cachyos-bore-lto;
  };
}
