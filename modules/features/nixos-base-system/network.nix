{
  flake.modules.nixos.nixos-base-system = {config, ...}: {
    networking.hostName = config.features.system.hostname;
  };
}
