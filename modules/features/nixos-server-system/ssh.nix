{
  flake.modules.nixos.nixos-server-system =
    { config, lib, ... }:
    let
      initrdHostKeyPath = "/etc/ssh/ssh_host_boot_ed25519_key";
      inherit (config.features.system) defaultGateway;
      inherit (config.features.system) ssh;
      user = _: cfg: {
        openssh.authorizedKeys.keys = cfg.authorizedKeys;
      };
    in
    {
      networking.firewall.interfaces.${defaultGateway.interface}.allowedTCPPorts = [
        ssh.port
      ];

      services.openssh = {
        enable = true;
        listenAddresses = [
          {
            addr = defaultGateway.source.address;
            inherit (ssh) port;
          }
        ];
        settings = {
          PasswordAuthentication = false;
          PermitRootLogin = "no";
        };
        hostKeys = [
          {
            path = initrdHostKeyPath;
            type = "ed25519";
          }
        ];
      };

      users.users = lib.mapAttrs user ssh.users;

      boot.initrd.secrets.${initrdHostKeyPath} = initrdHostKeyPath;
      boot.initrd.network.ssh = {
        enable = true;
        hostKeys = [ initrdHostKeyPath ];
        inherit (ssh) port;
        inherit (ssh.bootstrap) authorizedKeys;
      };

      services.fail2ban.jails.sshd = {
        settings = {
          port = toString ssh.port;
          filter = "sshd";
          maxretry = 5;
          bantime = 3600;
          findtime = 600;
        };
      };
    };
}
