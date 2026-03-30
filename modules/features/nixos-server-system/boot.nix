{
  flake.modules.nixos.nixos-server-system =
    { config, ... }:
    {
      boot = {
        loader.grub = {
          enable = true;
          forceInstall = true;
          inherit (config.features.system.disk) device;
        };
      };
    };
}
