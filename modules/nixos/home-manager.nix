{ config, inputs, ... }:
{
  flake.modules.nixos.pc = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.users.at3mic = {
      imports = [
        config.flake.modules.homeManager.at3mic
      ];
    };
  };
}
