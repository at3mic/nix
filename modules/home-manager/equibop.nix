{ ... }:
{
  flake.modules.homeManager.at3mic = {
    programs.equibop = {
      enable = true;

      equicord.settings = builtins.fromJSON (builtins.readFile ../../configs/equicord.json);
      settings = builtins.fromJSON (builtins.readFile ../../configs/equibop.json);
    };
  };
}
