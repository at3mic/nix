{ inputs, ... }:
{
  flake.modules.homeManager.at3mic = { pkgs, ... }: {
    imports = [
      inputs.spicetify.homeManagerModules.spicetify
    ];

    programs.spicetify = {
      enable = true;

      enabledExtensions = with inputs.spicetify.legacyPackages.${pkgs.system}.extensions; [
        adblockify
      ];
    };
  };
}
