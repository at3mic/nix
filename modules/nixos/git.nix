{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }:
    let
      gitCredentialEnv = pkgs.writeShellScript "git-credential-env" ''
        set -euo pipefail

        action="''${1:-get}"
        case "$action" in
          get) ;;
          *) exit 0 ;;
        esac

        env_file="''${GIT_CREDENTIAL_ENV_FILE:-/etc/nixos/.env}"
        [ -r "$env_file" ] || exit 0

        protocol=""
        host=""
        username=""

        while IFS= read -r line || [ -n "$line" ]; do
          line="''${line%$'\r'}"
          case "$line" in
            protocol=*) protocol="''${line#protocol=}" ;;
            host=*) host="''${line#host=}" ;;
            username=*) username="''${line#username=}" ;;
          esac
        done

        case "$host" in
          github.com|*.github.com) ;;
          *) exit 0 ;;
        esac

        set +u
        set -a
        # shellcheck disable=SC1090
        . "$env_file"
        set +a
        set -u

        token="''${GITHUB_TOKEN:-''${GH_TOKEN:-}}"
        [ -n "$token" ] || exit 0

        printf 'username=%s\n' "''${username:-x-access-token}"
        printf 'password=%s\n' "$token"
      '';
    in
    {
      # Provide GitHub HTTPS credentials globally from /etc/nixos/.env.
      programs.git = {
        enable = true;
        config = {
          credential.helper = "${gitCredentialEnv}";
        };
      };
    };
}
