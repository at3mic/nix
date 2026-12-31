{ inputs, ... }:
{
  flake.modules.homeManager.at3mic = {
    _module.args = { inherit inputs; };
    home.stateVersion = "27.05";
  };
}
