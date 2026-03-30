{
  flake.modules.nixos.nixos-desktop-system = {
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.limine.enable = true;
  };
}
