{
  flake.modules.nixos.nixos-desktop-system = {
    networking.useNetworkd = false;
    networking.nameservers = [ "8.8.8.8" ];
  };
}
