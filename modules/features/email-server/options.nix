{
  flake.modules.nixos.email-server =
    { lib, ... }:
    {
      options.features.email-server = {
        hostname = lib.mkOption {
          type = lib.types.str;
        };
        rootUser = lib.mkOption {
          type = lib.types.str;
        };
        passwdFile = lib.mkOption {
          type = lib.types.str;
        };
        sslCertFile = lib.mkOption {
          type = lib.types.str;
        };
        sslKeyFile = lib.mkOption {
          type = lib.types.str;
        };
        dkimKeyFile = lib.mkOption {
          type = lib.types.str;
        };
        listenAddress = lib.mkOption {
          type = lib.types.str;
          default = "0.0.0.0";
        };
        filesGroup = lib.mkOption {
          type = lib.types.str;
        };
        mailLocation = lib.mkOption {
          type = lib.types.str;
          default = "/var/spool/mail/vmail";
        };
      };
    };
}
# flake.modules.nixos.email-servers =
#   { lib, config, ... }:
#   let
#     strOption = lib.mkOption {
#       type = lib.types.str;
#     };
#     serverType = lib.mkSubmodule {
#       hostname = strOption;
#       rootUser = strOption;
#       passwdFile = strOption;
#       tlsKeyFile = strOption;
#       tlsCertFile = strOption;
#       dkimKeyFile = strOption;
#       listen = {
#         address = strOption;
#         interface = strOption;
#       };
#     };
#     containerName = hostname: "email-server-${hostname}";
#     userSecret =
#       hostname: name: _:
#       lib.nameValuePair "email-servers/${hostname}/users/${name}" {
#         restartUnits = [ "container@${containerName hostname}" ];
#       };
#     userPasswd =
#       hostname: name: _:
#       "${name}@${hostname}:${config.sops.placeholder."email-servers/${hostname}/users/${name}"}";
#     usersSecrets = hostname: users: lib.mapAttrs' (userSecret hostname) users;
#     usersPasswd =
#       hostname: users:
#       lib.pipe users [
#         (lib.mapAttrsToList (userPasswd hostname))
#         (lib.concatStringsSep "/")
#       ];
#     server =
#       vmailBaseDir: name: cfg:
#       let
#         passwdTemplate = "email-server-${hostname}-passwd";
#         dkimKeySecret = "email-servers/${hostname}/dkim/private-key";
#         passwdFile = config.sops.templates.${passwdTemplate}.path;
#         dkimKeyFile = config.sops.secrets.${dkimKeySecret}.path;
#         sslCertFile = "${config.security.acme.certs.${cfg.acmeHostname}.directory}/cert.pam";
#         sslKeyFile = "${config.security.acme.certs.${cfg.acmeHostname}.directory}/key.pam";
#         containerName = containerName hostname;
#         vmailDir = "${vmailBaseDir}/${hostname}";
#       in
#       lib.nameValuePair "email-server-${hostname}" {
#         sops.secrets = (usersSecrets hostname cfg.users) // {
#           ${dkimKeySecret} = {
#             restartUnits = [ "container@${containerName}" ];
#           };
#         };
#
#         sops.templates.${passwdTemplate} = {
#           restartUnits = [ "container@${containerName}" ];
#           content = usersPasswd hostname cfg.users;
#         };
#
#         security.acme.certs.${cfg.acmeHostname}.reloadServices = [
#           containerName
#         ];
#
#         systemd.tmpfiles.rules = [
#           "d ${vmailDir} 0750 root root -"
#         ];
#
#         # TODO: should starts after acme and sops
#         containers.${containerName} = {
#           autoStart = true;
#           privateUsers = "pick";
#           ephemeral = true;
#           privateNetwork = false;
#           bindMounts = {
#             ${vmailDir} = {
#               mountPoint = "/var/spool/mail/vmail";
#               isReadOnly = false;
#             };
#             ${passwdFile} = {
#               mountPoint = passwdFile;
#               isReadOnly = true;
#             };
#             ${dkimKeyFile} = {
#               mountPoint = dkimKeyFile;
#               isReadOnly = true;
#             };
#             ${sslCertFile} = {
#               mountPoint = sslCertFile;
#               isReadOnly = true;
#             };
#             ${sslKeyFile} = {
#               mountPoint = sslKeyFile;
#               isReadOnly = true;
#             };
#           };
#           config = {
#             imports = [
#               inputs.self.modules.nixos.email-server-container
#             ];
#
#             email-server = {
#               inherit hostname;
#               inherit (cfg) rootUser;
#               inherit (cfg) listen;
#               inherit passwdFile;
#               inherit dkimKeyFile;
#               inherit sslCertFile;
#               inherit sslKeyFile;
#             };
#
#             networking.firewall.interfaces.${cfg.listen.interface}.allowedTCPPorts = [
#               25
#               587
#               993
#             ];
#
#             users.groups.acme = { };
#
#             system.activationScripts = ''
#               chown root:${config.services.dovecot2.group} ${passwdFile}
#               chown root:${config.services.rspamd.group} ${dkimKeyFile}
#               chown root:acme ${sslCertFile}
#               chown root:acme ${sslKeyFile}
#             '';
#
#             system.stateVersion = config.system.stateVersion;
#           };
#         };
#       };
#   in
#   lib.mkMerge [
#     {
#       options.features.email = {
#         servers = lib.mkOption {
#           type = lib.types.attrsOf serverType;
#         };
#         vmailBaseDir = lib.mkOption {
#           type = lib.types.str;
#         };
#       };
#     }
#     (lib.mapAttrs' server config.aspects.email-servers)
#   ];
