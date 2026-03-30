{
  flake.modules.nixos.email-server =
    {
      config,
      ...
    }:
    {
      users.users."postfix" = {
        createHome = true;
        home = "/var/spool/postfix";
        extraGroups = [config.features.email-server.filesGroup];
      };

      services.postfix = {
        enable = true;

        settings.main = {
          message_size_limit = 5242880;
          myhostname = config.features.email-server.hostname;
          mydomain = config.features.email-server.hostname;
          mydestination = [ "localhost" ];
          relayhost = [ ];
          inet_interfaces = [
            config.features.email-server.listenAddress
          ];
          mynetworks_style = "host";
          smtpd_relay_restrictions = [ "reject_unauth_destination" ];
          smtpd_recipient_restrictions = [
            "permit_mynetworks"
            "reject_unknown_recipient_domain"
            "reject_unlisted_recipient"
          ];

          smtpd_helo_required = true;
          disable_vrfy_command = true;

          virtual_mailbox_domains = [
            config.features.email-server.hostname
          ];

          mailbox_transport = "lmtp:unix:/var/spool/postfix/dovecot-lmtp";
          virtual_transport = "lmtp:unix:/var/spool/postfix/dovecot-lmtp";

          smtpd_tls_security_level = "encrypt";
          smtpd_tls_auth_only = true;
          smtpd_tls_chain_files = [
            config.features.email-server.sslKeyFile
            config.features.email-server.sslCertFile
          ];

          smtpd_client_message_rate_limit = 10;
          smtpd_client_recipient_rate_limit = 50;
          smtpd_client_connection_count_limit = 10;
          anvil_rate_time_unit = "61s";
        };

        virtual = ''
          hostmaster@${config.features.email-server.hostname} ${config.features.email.rootUser}@${config.features.email.hostname}
          postmaster@${config.features.email-server.hostname} ${config.features.email.rootUser}@${config.features.email.hostname}
          abuse@${config.features.email-server.hostname} ${config.features.email.rootUser}@${config.features.email.hostname}
          root@${config.features.email-server.hostname} ${config.features.email.rootUser}@${config.features.email.hostname}
          contact@${config.features.email-server.hostname} ${config.features.email.rootUser}@${config.features.email.hostname}
          ca@${config.features.email-server.hostname} ${config.features.email.rootUser}@${config.features.email.hostname}
        '';

        enableSmtp = true;
        enableSubmission = true;
        submissionOptions = {
          syslog_name = "postfix/submission";
          smtpd_relay_restrictions = "permit_sasl_authenticated,reject";
          smtpd_recipient_restrictions = "permit_sasl_authenticated,reject";
          smtpd_sasl_auth_enable = "yes";
          smtpd_sasl_type = "dovecot";
          smtpd_sasl_path = "/var/spool/postfix/auth";
        };
      };
    };
}
