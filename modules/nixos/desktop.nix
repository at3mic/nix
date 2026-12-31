{ ... }:
{
  flake.modules.nixos.pc = {
    # Enable the KDE Plasma Desktop Environment.
    services.displayManager.plasma-login-manager.enable = true;
    services.desktopManager.plasma6.enable = true;

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "pl";
      variant = "";
    };

    # Configure console keymap
    console.keyMap = "pl2";
  };
}
