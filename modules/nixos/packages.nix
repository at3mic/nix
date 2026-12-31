{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      git
      wget
      fastfetch
      nixfmt
      keyd
      pciutils
      jdk25_headless
      python3
      python3Packages.pip

      kdePackages.ksshaskpass
      kdePackages.kate
    ];
  };
}
