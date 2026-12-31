{ ... }:
{
  flake.modules.nixos.pc = {
    environment.sessionVariables.LD_LIBRARY_PATH = [
      "/run/opengl-driver/lib"
      "/run/opengl-driver-32/lib"
    ];
  };
}
