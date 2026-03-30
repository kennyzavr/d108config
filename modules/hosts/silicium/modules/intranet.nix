{
  flake.modules.nixos.silicium =
    {
      config,
      ...
    }:
    {
      sops.secrets."intranet/private-key" = {
      };
      sops.secrets."intranet/peers/calcium/preshared-key" = {
      };

      networking.nameservers = [ "10.0.128.1" ];

      networking.wg-quick.interfaces.intranet = {
        address = [ "10.0.128.32/32" ];
        #address = ["0.0.0.0/0"];
        privateKeyFile = config.sops.secrets."intranet/private-key".path;
        # dns = ["10.0.128.1"];
        peers = [
          {
            allowedIPs = [ "10.0.128.0/24" ];
            # allowedIPs = ["0.0.0.0/0"];
            publicKey = "BBb9adAK/kf2fMUthv0MsviWOhieyPDNyNwpY/TrRRU=";
            presharedKeyFile = config.sops.secrets."intranet/peers/calcium/preshared-key".path;
            persistentKeepalive = 25;
            endpoint = "194.87.213.161:14811";
          }
        ];
      };

      # networking.wireguard.enable = true;
      # networking.wireguard.interfaces.intranet = {
      #   ips = ["10.0.128.32/32"];
      #   privateKeyFile = config.sops.secrets."intranet/private-key".path;
      #   # dns = ["10.0.128.1"];
      #   peers = [
      #     {
      #       # allowedIPs = ["10.0.128.0/24"];
      #       allowedIPs = ["0.0.0.0/0"];
      #       publicKey = "BBb9adAK/kf2fMUthv0MsviWOhieyPDNyNwpY/TrRRU=";
      #       presharedKeyFile = config.sops.secrets."intranet/peers/calcium/preshared-key".path;
      #       persistentKeepalive = 25;
      #       endpoint = "194.87.213.161:14811";
      #     }
      #   ];
      # };
    };
}
