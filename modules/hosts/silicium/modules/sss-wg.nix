{
  flake.modules.nixos.silicium =
    {
      config,
      ...
    }:
    {
      sops.secrets."sss-wg/private-key" = { };
      sops.secrets."sss-wg/preshared-key" = { };

      networking.hosts = {
        "10.8.0.1" = [
          "shadow-shift-studio.ru"
          "gitlab.shadow-shift-studio.ru"
          "nextcloud.shadow-shift-studio.ru"
          "vpn.shadow-shift-studio.ru"
        ];
      };

      networking.wireguard.enable = true;
      networking.wireguard.interfaces.sss-wg = {
        ips = [ "10.8.0.13/24" ];
        privateKeyFile = config.sops.secrets."sss-wg/private-key".path;
        peers = [
          {
            allowedIPs = [ "10.8.0.0/24" ];
            publicKey = "TLFC5DmZPe2F7ztMT6n5QolN95M+nfDyOX52FPgKwwI=";
            presharedKeyFile = config.sops.secrets."sss-wg/preshared-key".path;
            persistentKeepalive = 25;
            endpoint = "158.160.201.92:51820";
          }
        ];
      };
    };
}
