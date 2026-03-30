{ self, ... }:
{
  flake.modules.nixos.calcium-intranet =
    { config, ... }:
    let
      hostname = "email.d108.internal";
      mailLocation = "/var/lib/intranet-email";
      passwdFile = config.sops.templates."intranet-email-server-passwd".path;
      dkimKeyFile = config.sops.secrets."intranet/email/dkim/key".path;
      sslDir = config.security.acme.certs.${hostname}.directory;
      sslCertFile = "${sslDir}/cert.pem";
      sslKeyFile = "${sslDir}/key.pem";
      filesGroup = "email-server";
      listenInterface = "wg0";
      listenAddress = "10.0.128.3";
    in
    {
      networking.firewall.interfaces.${listenInterface}.allowedTCPPorts = [
        25
        587
        993
      ];

      sops = {
        secrets."intranet/email/dkim/key" = {
          owner = "rspamd";
          group = "rspamd";
          restartUnits = [ "rspamd.service" ];
        };

        secrets."intranet/email/users/me" = {
          restartUnits = [ "dovecot.service" ];
        };

        templates."intranet-email-server-passwd" = {
          mode = "0600";
          owner = "dovecot2";
          group = "dovecot2";
          restartUnits = [ "dovecot.service" ];
          content = ''
            me@${hostname}:{SHA512-CRYPT}${config.sops.placeholder."intranet/email/users/me"}
          '';
        };
      };

      containers.intranet-email-server = {
        autoStart = true;
        privateUsers = "pick";
        ephemeral = true;
        privateNetwork = false;
        bindMounts = {
          ${mailLocation} = {
            mountPoint = mailLocation;
            isReadOnly = false;
          };
          ${passwdFile} = {
            mountPoint = passwdFile;
            isReadOnly = true;
          };
          ${dkimKeyFile} = {
            mountPoint = dkimKeyFile;
            isReadOnly = true;
          };
          ${sslCertFile} = {
            mountPoint = sslCertFile;
            isReadOnly = true;
          };
          ${sslKeyFile} = {
            mountPoint = sslKeyFile;
            isReadOnly = true;
          };
        };
        config = {
          imports = [ self.modules.nixos.email-server ];

          features.email-server = {
            inherit hostname;
            rootUser = "me";
            inherit passwdFile;
            inherit sslCertFile;
            inherit sslKeyFile;
            inherit dkimKeyFile;
            inherit listenAddress;
            inherit filesGroup;
          };

          users.groups.${filesGroup} = { };

          systemd.tmprules.settings."10-adjust-mounts-ownership" = {
            ${passwdFile}.z = {
              mode = "0440";
              user = "root";
              group = filesGroup;
            };
            ${sslCertFile}.z = {
              mode = "0440";
              user = "root";
              group = filesGroup;
            };
            ${sslKeyFile}.z = {
              mode = "0440";
              user = "root";
              group = filesGroup;
            };
            ${dkimKeyFile}.z = {
              mode = "0440";
              user = "root";
              group = filesGroup;
            };
          };

          system.stateVersion = config.system.stateVersion;
        };
      };
    };
}
