{ ... }:
{
  flake.modules.nixos.pc = { config, ... }: {
    # Keep at most five boot menu entries.
    boot.loader.grub.configurationLimit = 5;

    # Prune old system generations and garbage-collect daily.
    nix.gc = {
      automatic = true;
      dates = "daily";
    };

    systemd.services.nix-gc.preStart = ''
      ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --delete-generations +5
    '';
  };
}
