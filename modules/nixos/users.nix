{ ... }:
{
  flake.modules.nixos.pc = { pkgs, ... }: {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users."at3mic" = {
      isNormalUser = true;
      description = "at3mic";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [
        kdePackages.kate
        # thunderbird
      ];
    };
  };
}
