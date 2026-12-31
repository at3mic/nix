{ ... }:
{
  flake.modules.nixos.pc = {
    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "pl";
      variant = "";
    };

    # Configure console keymap
    console.keyMap = "pl2";
  };
}
