{
  flake.modules.nixos.calcium-hardware = {
    boot = {
      kernelModules = [ ];
      extraModulePackages = [ ];
      initrd.availableKernelModules = [
        "ata_piix"
        "floppy"
        "sd_mod"
      ];
      initrd.kernelModules = [ ];
    };

    virtualisation.hypervGuest.enable = true;
  };
}
