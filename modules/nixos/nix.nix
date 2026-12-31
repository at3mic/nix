{ inputs, ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    # Lix is a drop-in replacement for Nix.
    nix.package = pkgs.lixPackageSets.stable.lix;

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    # Overlays
    nixpkgs.overlays = [
      inputs.cachy-kernel.overlays.pinned # Prevent NixOS from building kernel from source code
    ];

    nix.settings = {
      experimental-features = [ "nix-command" "flakes" ];
      substituters = [ "https://cache.nixos.org/" "https://cache.lantian.pub/lantian" ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      ];
      # Ryoku's CI uses these too; prevents uncached desktop builds from OOMing.
      max-jobs = 2;
      cores = 2;
    };
  };
}
