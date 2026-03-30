{
  flake.modules.nixos.email-server =
    { config, ... }:
    {
      services.rspamd = {
        enable = true;

        user = "rspamd";
        group = "rspamd";

        postfix.enable = true;
        postfix.config = {
          non_smtpd_milters = [
            "unix:/run/rspamd/rspamd-milter.sock"
          ];
          smtpd_milters = [
            "unix:/run/rspamd/rspamd-milter.sock"
          ];
          milter_default_action = "accept";
          milter_protocol = "6";
        };

        locals = {
          "redis.conf" = {
            enable = true;
            text = ''
              servers = "${config.services.redis.servers.rspamd.unixSocket}";
            '';
          };

          "classifier-bayes.conf" = {
            enable = true;
            text = ''
              backend = "redis";
              autolearn = true;
            '';
          };
          "dkim_signing.conf" = {
            enable = true;
            text = ''
              # Enable DKIM signing
              enabled = true;

              # sasl username does not contain domain e.g. foo@domain.tld
              allow_username_mismatch = true;

              # Default signing configuration
              domain {
                ${config.features.email-server.hostname} {
                  selector = "mail";
                  path = "${config.features.email-server.dkimKeyFile}";
                }
              }

              # Sign outbound mail only
              sign_authenticated = true;
              sign_local = true;
              sign_inbound = false;

              # Default settings
              use_esld = true;
              check_pubkey = true;
            '';
          };

          "spf.conf" = {
            enable = true;
            text = "";
          };

          "dmarc.conf" = {
            enable = true;
            text = "";
          };

          "greylist.conf" = {
            enable = true;
            text = ''
              timeout = 5m;
            '';
          };

          "actions.conf" = {
            enable = true;
            text = ''
              reject = 15;
              add_header = 6;
              greylist = 4;
            '';
          };
        };
      };

      services.redis.servers.rspamd = {
        enable = true;
        port = 0;
        inherit (config.services.rspamd) user;
      };
    };
}
