{
  flake.modules.nixos.dns =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    let
      cfg = config.features.dns;
      bindPkg = pkgs.bind;
      bindNamedExe = lib.getExe' bindPkg "named";
      bindRndcExe = lib.getExe' bindPkg "rndc";
      nodeType = lib.types.submodule {
        options = {
          address = lib.mkOption {
            type = lib.types.str;
          };
        };
      };
      zoneType = lib.types.submodule {
        options = {
          network = {
            address = lib.mkOption {
              type = lib.types.str;
            };
            prefixLength = lib.mkOption {
              type = lib.types.int;
            };
          };
          file = lib.mkOption {
            type = lib.types.nullOr (lib.types.either lib.types.str lib.types.path);
          };
        };
      };
      bindRndcMacType = "hmac-sha256";
      bindRndcKeyFile = "/etc/bind/rndc.key";
      testRndcKeyFile = pkgs.writeTextFile {
        name = "testrndc.key";
        text = ''
          key "rndc-key" {
            algorithm ${bindRndcMacType};
            secret "0123456789abcdefghijklmnopqrstuvw=";
          };
        '';
      };
      mkCacheNetworks =
        _: zoneCfg: " ${zoneCfg.network.address}/${toString zoneCfg.network.prefixLength}; ";
      mkZone =
        dnsCfg: zoneName: zoneCfg:
        let
          nodesHeader = if dnsCfg.kind == "master" then "allow-transfer" else "masters";
          transferKey = lib.optionalString (dnsCfg.transferKeyFile != null) "key transfer-key";

          nodes = lib.concatMapStrings (node: " ${node.address} ${transferKey}; ") dnsCfg.nodes;
          network = "${zoneCfg.network.address}/${toString zoneCfg.network.prefixLength}";

          notify = lib.optionalString (dnsCfg.kind == "master") ''
            notify explicit;
            also-notify {
              ${lib.concatMapStrings (node: "${node.address};") dnsCfg.nodes}
            };
          '';
          update = lib.optionalString (dnsCfg.acmeKeyFile != null) ''
            allow-update {
              key "acme-key";
            };
          '';
        in
        ''
          zone "${zoneName}" {
            type "${dnsCfg.kind}";
            file "/var/lib/named/${zoneName}";
            ${nodesHeader} {
              ${nodes}
            };
            allow-query {
              ${network};
            };
            ${notify}
            ${update}
          };
        '';
      mkCfg = dnsCfg: ''
        include "${testRndcKeyFile}";

        key "transfer-key" {
          algorithm hmac-sha256;
          secret "${dnsCfg.transferKeyFile}";
        };

        key "acme-key" {
          algorithm hmac-sha256;
          secret "${dnsCfg.transferKeyFile}";
        };

        controls {
          inet 127.0.0.1 allow { localhost; } keys { "rndc-key" };
        };

        acl cachenetworks { localhost; ${lib.concatStrings (lib.mapAttrsToList mkCacheNetworks dnsCfg.zones)}};

        options {
          listen-on { any; };
          listen-on-v6 { none; };
          allow-query-cache { cachenetworks; };
          forward first;
          forwarders { 8.8.8.8; 1.1.1.1; };
          directory "var/lib/named";
          pid-file "/run/named/named.pid";
          rate-limit {
            responses-per-second 10;
            window 5;
            slip 2;
            ipv4-prefix-length 24;
            ipv6-prefix-length 56;
            log-only no;
          };
        };

        logging {
          channel default_log {
            file "default.log" versions 5 size 10m;
            severity info;
            print-time yes;
            print-category yes;
            print-severity yes;
          };

          channel security_log {
            file "security.log" versions 5 size 5m;
            severity notice;
            print-time yes;
            print-category yes;
            print-severity yes;
          };

          channel queries_log {
            file "queries.log" versions 3 size 50m;
            severity info;
            print-time yes;
          };

          category default   { default_log; };
          category security  { security_log; };
          category rate-limit { security_log; };
          category xfer-in   { default_log; };
          category xfer-out  { default_log; };
          category notify    { default_log; };

          # can be enabled only temporary
          # category queries { queries_log; };
        };

        ${lib.concatStrings (lib.mapAttrsToList (mkZone dnsCfg) dnsCfg.zones)}
      '';
      cfgFile = pkgs.writeTextFile {
        name = "named.conf";
        checkPhase = ''
          runHook preCheck
          echo "Checking named configuration file...";
          ${lib.getExe' bindPkg "named-checkconf"} -z $target -t /var/lib/named
          runHook postCheck
        '';
        derivationArgs = {
          doCheck = true;
          postCheck = ''
            substitudeInPlace $target --replace-fail ${testRndcKeyFile} ${bindRndcKeyFile}
          '';
        };
        text = mkCfg cfg;
      };
    in
    {
      options.features.dns = {
        kind = lib.mkOption {
          type = lib.types.enum [
            "master"
            "slave"
          ];
        };
        transferKeyFile = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
        };
        acmeKeyFile = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
        };
        nodes = lib.mkOption {
          type = lib.types.listOf nodeType;
        };
        zones = lib.mkOption {
          type = lib.types.attrsOf zoneType;
        };
      };

      config = {
        networking.resolvconf.useLocalResolver = true;

        users.users.bind = {
          group = "bind";
          isSystemUser = true;
        };

        users.groups.bind = { };

        systemd.tmpfiles.settings."bind"."/var/lib/named".d = {
          user = "bind";
          group = "bind";
          age = "-";
        };

        systemd.services."bind" = {
          after = [ "network.target" ];
          wantedBy = [ "multi-user.target" ];

          restartTriggers =
            lib.filter (f: f != null) (lib.mapAttrsToList (_: z: z.file) cfg.zones)
            ++ (lib.optional (cfg.transferKeyFile != null) cfg.transferKeyFile)
            ++ (lib.optional (cfg.acmeKeyFile != null) cfg.acmeKeyFile);

          preStart = ''
            if ! [ -f ${bindRndcKeyFile} ]; then
              ${lib.getExe' bindPkg "rndc-confgen"} -c ${bindRndcKeyFile} -a -A ${bindRndcMacType} 2>/dev/null
            fi

            ${lib.concatStringsSep "\n" (
              lib.mapAttrsToList (zoneName: zoneCfg: ''
                rm -f /var/lib/named/${zoneName}.jnl
                ${lib.optionalString (
                  cfg.kind == "master"
                ) "install -m 0640 ${zoneCfg.file} /var/lib/named/${zoneName}"}
              '') cfg.zones
            )}
          '';

          sericeConfig = {
            Type = "forking";
            ExecStart = "${bindNamedExe} -4 -c ${cfgFile}";
            ExecReload = "${bindRndcExe} -k '${bindRndcKeyFile}' reload";
            ExecStop = "${bindRndcExe} -k '${bindRndcKeyFile}' stop";
            User = "bind";
            RuntimeDirectory = "named";
            RuntimeDirectoryPreserve = true;
            ConfigurationDirectory = "bind";
            # ReadWritePaths = [
            #   "/var/lib/named"
            # ];
            CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
            AmbientCapabilities = "CAP_NET_BIND_SERVICE";
            # Security
            NoNewPrivileges = true;
            # Sandboxing
            ProtectSystem = "strict";
            ReadOnlyPaths = "/sys";
            ProtectHome = true;
            PrivateTmp = true;
            PrivateDevices = true;
            PrivateMounts = true;
            ProtectHostname = true;
            ProtectClock = true;
            ProtectKernelTunables = true;
            ProtectKernelModules = true;
            ProtectKernelLogs = true;
            ProtectControlGroups = true;
            ProtectProc = "invisible";
            ProcSubset = "pid";
            RemoveIPC = true;
            RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6 AF_NETLINK" ];
            LockPersonality = true;
            MemoryDenyWriteExecute = true;
            RestrictRealtime = true;
            RestrictSUIDSGID = true;
            RestrictNamespaces = true;
            # System Call Filtering
            SystemCallArchitectures = "native";
            SystemCallFilter = "~@mount @debug @clock @reboot @resources @privileged @obsolete acct modify_ldt add_key adjtimex clock_adjtime delete_module fanotify_init finit_module get_mempolicy init_module io_destroy io_getevents iopl ioperm io_setup io_submit io_cancel kcmp kexec_load keyctl lookup_dcookie migrate_pages move_pages open_by_handle_at perf_event_open process_vm_readv process_vm_writev ptrace remap_file_pages request_key set_mempolicy swapoff swapon uselib vmsplice";
          };
        };
      };
    };
}
