{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    programs.nix-ld.enable = true;

    programs.nix-ld.libraries = with pkgs; [
      stdenv.cc.cc
      icu
      openssl
      zlib
      libx11
      libxext
      libxrender
      libxrandr
      libxi
      libxcursor
      libxinerama
      libxxf86vm
      libxcb
      libxkbcommon
      wayland
      mesa
      alsa-lib
      libpulseaudio
    ];
  };
}
