{
  flake.modules.nixos.nixos-server-system =
    { config, ... }:
    let
      inherit (config.features.system) defaultGateway;
    in
    {
      systemd.network.enable = true;
      boot.initrd.network.enable = true;
      boot.initrd.systemd.network.enable = true;

      networking = {
        interfaces.${defaultGateway.interface}.ipv4.addresses = [
          {
            inherit (defaultGateway.source) address;
            inherit (defaultGateway.source) prefixLength;
          }
        ];

        defaultGateway = {
          inherit (defaultGateway) interface;
          inherit (defaultGateway) address;
        };

        useDHCP = false;
        useNetworkd = true;
      };
    };
}
