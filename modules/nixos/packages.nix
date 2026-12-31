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

      libx11
      libxext
      libxrender
      libxrandr
      libxi
      libxcursor
      libxinerama
      libxxf86vm
      libxcb
    ];
  };
}
