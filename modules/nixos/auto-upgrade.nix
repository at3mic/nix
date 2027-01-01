{ ... }:
{
  flake.modules.nixos.pc = { config, pkgs, ... }: {
    # Automatic updates
    system.autoUpgrade = {
      enable = true;
      flake = "/etc/nixos";
      dates = "*-*-* 00/3:00:00";
      persistent = true;
      allowReboot = false;
      upgrade = false;
      runGarbageCollection = true;
    };

    # Update the local flake.lock, commit it and push it before upgrading.
    systemd.services.flake-update = {
      description = "Update flake.lock and push it";
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      before = [ "nixos-upgrade.service" ];
      requiredBy = [ "nixos-upgrade.service" ];

      path = [ pkgs.coreutils pkgs.git config.nix.package ];

      environment.GIT_TERMINAL_PROMPT = "0";

      serviceConfig = {
        Type = "oneshot";
        TimeoutStartSec = "10min";
      };

      script = ''
        set -euo pipefail

        git_() {
          ${pkgs.git}/bin/git -C /etc/nixos \
            -c safe.directory=/etc/nixos \
            -c user.name=at3mic \
            -c user.email=295322090+at3mic@users.noreply.github.com \
            "$@"
        }

        ${config.nix.package}/bin/nix flake update --flake /etc/nixos

        if [ -n "$(git_ status --porcelain -- flake.lock)" ]; then
          git_ add flake.lock
          git_ commit -m "chore: Update flake.lock" -- flake.lock
        else
          echo "flake.lock unchanged"
        fi

        git_ push origin HEAD
      '';
    };
  };
}
