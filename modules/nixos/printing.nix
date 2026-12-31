{ ... }:
{
  flake.modules.nixos.pc = {
    # Enable CUPS to print documents.
    services.printing.enable = true;
  };
}
