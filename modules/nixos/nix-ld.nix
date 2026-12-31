{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    programs.nix-ld.enable = true;

    # Libraries for non-Nix binaries such as Minecraft's downloaded JRE/natives.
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
