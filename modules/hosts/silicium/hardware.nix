{
  flake.modules.nixos.silicium-hardware =
    {
      config,
      lib,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      fileSystems."/" = {
        device = "/dev/disk/by-label/NixOS-Root";
        fsType = "ext4";
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-label/NixOS-Boot";
        fsType = "vfat";
      };

      swapDevices = [
        { device = "/dev/disk/by-label/NixOS-Swap"; }
      ];

      boot = {
        initrd = {

          systemd.enable = true;
          luks.fido2Support = false; # becouse of systemd

          luks.devices."cryptroot" = {
            device = "/dev/disk/by-label/NixOS-Encrypted";
            crypttabExtraOpts = [ "fido2-device=auto" ];
          };

          availableKernelModules = [
            "xhci_pci"
            "nvme"
            "usbhid"
            "rtsx_usb_sdmmc"
            "hid_generic"
          ];
          kernelModules = [
            "dm-snapshot"
            "cryptd"
          ];
        };
        kernelModules = [
          "kvm-intel"
          "i915"
        ];
        kernelParams = [
          "nvme_core.default_ps_max_latency_us=0"
        ];
      };

      networking.useDHCP = lib.mkDefault true;
      hardware = {
        cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

        graphics = {
          enable = true;
        };
        nvidia = {
          modesetting.enable = true;
          powerManagement.enable = true;
          open = true;
          nvidiaSettings = true;
          package = config.boot.kernelPackages.nvidiaPackages.stable;
        };
      };

      services.xserver.videoDrivers = [ "nvidia" ];
    };
}
