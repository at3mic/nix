{ ... }:
{
  flake.modules.homeManager.at3mic = {
    programs.git = {
      enable = true;

      settings = {
        user.name = "at3mic";
        user.email = "295322090+at3mic@users.noreply.github.com";
        safe.directory = "/etc/nixos";
        # GitHub HTTPS credentials come from the global NixOS git helper,
        # which reads the token from /etc/nixos/.env.
      };
    };
  };
}
