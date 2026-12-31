{ ... }:
{
  flake.modules.nixos.pc = {
    # Enable AppImages
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
