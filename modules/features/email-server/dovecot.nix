{
  flake.modules.nixos.email-server =
    { config, ... }:
    {
      users.users."vmail" = {
        createHome = true;
        home = config.features.email-server.mailLocation;
      };

      users.users."dovecot2" = {
        extraGroups = [config.features.email-server.filesGroup];
      };

      services.dovecot2 = {
        enable = true;

        user = "dovecot2";
        group = "dovecot2";

        enableLmtp = true;
        enableImap = true;
        enablePAM = false;

        createMailUser = true;
        mailUser = "vmail";
        mailGroup = "vmail";
        mailLocation = "maildir:~/Maildir";

        sslServerCert = config.email-server.sslSertFile;
        sslServerKey = config.email-server.sslKeyFile;

        mailboxes = {
          All = {
            auto = "create";
            autoexpunge = null;
            specialUse = "All";
          };
          Archive = {
            auto = "create";
            autoexpunge = null;
            specialUse = "Archive";
          };
          Drafts = {
            auto = "create";
            autoexpunge = null;
            specialUse = "Drafts";
          };
          Flagged = {
            auto = "create";
            autoexpunge = null;
            specialUse = "Flagged";
          };
          Junk = {
            auto = "create";
            autoexpunge = "60d";
            specialUse = "Junk";
          };
          Sent = {
            auto = "create";
            autoexpunge = null;
            specialUse = "Sent";
          };
          Trash = {
            auto = "create";
            autoexpunge = "60d";
            specialUse = "Trash";
          };
        };

        extraConfig = ''
          listen = ${config.features.email-server.listenAddress}

          ssl = required

          auth_username_format = %u
          auth_mechanisms = plain login
          disable_plaintext_auth = no
          passdb {
            driver = passwd-file
            args = ${config.features.email-server.passwdFile}
          }

          userdb {
            driver = static
            args = uid=vmail gid=vmail username_format=%u home=/var/spool/mail/vmail/%d/%n
          }

          service lmtp {
            unix_listener /var/spool/postfix/dovecot-lmtp {
              mode = 0600
              user = postfix
              group = postfix
            }
          }

          service auth {
            unix_listener /var/spool/postfix/auth {
              mode = 0600
              user = postfix
              group = postfix
            }
          }
        '';
      };
    };
}
