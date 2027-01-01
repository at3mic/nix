{ inputs, ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }:
    let
      hyperfluentGrubThemeSrc = pkgs.fetchurl {
        url = "https://github.com/Coopydood/HyperFluent-GRUB-Theme/releases/download/v1.0.1/hyperfluent-nixos.tar.gz";
        hash = "sha256-s88ENWmMrwH92+KJ59rL5X7ehfQBRlmZScgZ+K0UOFc=";
      };

      hyperfluentGrubTheme = pkgs.runCommand "hyperfluent-grub-theme" { } ''
        mkdir -p "$out"
        ${pkgs.unzip}/bin/unzip -q ${hyperfluentGrubThemeSrc} -d "$out"
      '';
    in
    {
      # Use the GRUB EFI boot loader.
      boot.loader.efi.efiSysMountPoint = "/boot";
      boot.loader.efi.canTouchEfiVariables = false;

      boot.loader.grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        efiInstallAsRemovable = true; # I have an MSI motherboard...
        useOSProber = true;
        theme = hyperfluentGrubTheme;
        gfxmodeEfi = "1920x1080x32,1920x1080,auto";
        gfxpayloadEfi = "1920x1080";
      };

      # Use CachyOS kernel.
      boot.kernelPackages = inputs.cachy-kernel.legacyPackages.${pkgs.system}.linuxPackages-cachyos-bore-lto;
    };
}
