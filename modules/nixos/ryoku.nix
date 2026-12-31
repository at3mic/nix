{ inputs, ... }:
{
  flake.modules.nixos.pc = {
    imports = [
      inputs.ryoku.nixosModules.default
    ];

    programs.ryoku = {
      enable = true;
      defaultCompositor = "hyprland";
    };

    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };
}
