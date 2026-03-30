{
  flake.modules.nixos.postfix =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    let
      cfg = config.features.email.postfix;
      package = pkgs.postfix;
      mainType = lib.types.submodule {
        freeformType =
          with lib.types;
          attrsOf (
            nullOr (oneOf [
              bool
              int
              path
              str
              (listOf str)
            ])
          );

        options = { };
      };
      masterType = lib.types.submodule (
        {
          options,
          config,
          name,
          ...
        }:
        {
          options = {
            name = lib.mkOption {
              type = lib.types.str;
              default = name;
            };

            type = lib.mkOption {
              type = lib.types.enum [
                "inet"
                "unix"
                "unix-dgram"
                "fifo"
                "pass"
              ];
              default = "unix";
            };

            private = lib.mkOption {
              type = lib.types.bool;
              example = false;
            };

            privileged = lib.mkOption {
              type = lib.types.bool;
            };

            chroot = lib.mkOption {
              type = lib.types.bool;
            };

            wakeup = lib.mkOption {
              type = lib.types.int;
            };

            wakeupUnusedComponent = lib.mkOption {
              type = lib.types.bool;
            };

            maxproc = lib.mkOption {
              type = lib.types.int;
            };

            command = lib.mkOption {
              type = lib.types.str;
              default = name;
            };

            args = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [ ];
            };

            rawEntry = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [ ];
              internal = true;
            };
          };

          config.rawEntry =
            let
              mkBool = bool: if bool then "y" else "n";
              mkArg = arg: "${lib.optionalString (lib.hasPrefix "-" arg) "\n  "}${arg}";
              maybeOption = fun: option: if options.${option}.isDefined then fun config.${option} else "-";
              wakeup =
                let
                  wakeupDefined = options.wakeup.isDefined;
                  wakeupUCDefined = options.wakeupUnusedComponent.isDefined;
                  finalValue =
                    toString config.wakeup + lib.optionalString (wakeupUCDefined && !config.wakeupUnusedComponent) "?";
                in
                if wakeupDefined then finalValue else "-";

            in
            [
              config.name
              config.type
              (maybeOption mkBool "private")
              (maybeOption (b: mkBool (!b)) "privileged")
              (maybeOption mkBool "chroot")
              wakeup
              (maybeOption toString "maxproc")
              (config.command + " " + lib.concatMapStringsSep " " mkArg config.args)
            ];
        }
      );
      instanceType = lib.types.submodule {
        options = {
          isPrimary = lib.mkOption {
            type = lib.types.bool;
          };
          runtimeDir = lib.mkOption {
            type = lib.types.str;
          };
          staticDir = lib.mkOption {
            type = lib.types.str;
          };
          main = lib.mkOption {
            type = mainType;
            default = { };
          };
          master = lib.mkOption {
            type = lib.types.attrsOf masterType;
            default = { };
          };
        };
      };
      mkMainCf =
        cfg:
        let
          escape = lib.replaceStrings [ "$" ] [ "$$" ];
          mkList = items: "\n  " + lib.concatStringsSep ",\n  " items;
          mkVal =
            value:
            if lib.isList value then
              mkList value
            else
              " "
              + (
                if value == true then
                  "yes"
                else if value == false then
                  "no"
                else
                  toString value
              );
          mkEntry = name: value: "${escape name} =${mkVal value}";
        in
        lib.concatStringsSep "\n" (
          lib.mapAttrsToList mkEntry (lib.filterAttrsRecursive (_: value: value != null) cfg)
        );
      mkMasterCf =
        cfg:
        let

          labels = [
            "# service"
            "type"
            "private"
            "unpriv"
            "chroot"
            "wakeup"
            "maxproc"
            "command + args"
          ];

          labelDefaults = [
            "# "
            ""
            "(yes)"
            "(yes)"
            "(no)"
            "(never)"
            "(100)"
            ""
            ""
          ];

          masterCf = lib.mapAttrsToList (lib.const (lib.getAttr "rawEntry")) cfg;

          # A list of the maximum width of the columns across all lines and labels
          maxWidths =
            let
              foldLine =
                line: acc:
                let
                  columnLengths = map lib.stringLength line;
                in
                lib.zipListsWith lib.max acc columnLengths;
              # We need to handle the last column specially here, because it's
              # open-ended (command + args).
              lines = [
                labels
                labelDefaults
              ]
              ++ (map (l: lib.init l ++ [ "" ]) masterCf);
            in
            lib.foldr foldLine (lib.genList (lib.const 0) (lib.length labels)) lines;

          # Pad a string with spaces from the right (opposite of fixedWidthString).
          pad =
            width: str:
            let
              padWidth = width - lib.stringLength str;
              padding = lib.concatStrings (lib.genList (lib.const " ") padWidth);
            in
            str + lib.optionalString (padWidth > 0) padding;

          # It's + 2 here, because that's the amount of spacing between columns.
          fullWidth = lib.foldr (width: acc: acc + width + 2) 0 maxWidths;

          formatLine = line: lib.concatStringsSep "  " (lib.zipListsWith pad maxWidths line);

          formattedLabels =
            let
              sep = "# " + lib.concatStrings (lib.genList (lib.const "=") (fullWidth + 5));
              lines = [
                sep
                (formatLine labels)
                (formatLine labelDefaults)
                sep
              ];
            in
            lib.concatStringsSep "\n" lines;

        in
        formattedLabels
        + "\n"
        + lib.concatMapStringsSep "\n" formatLine masterCf
        + "\n"
        + cfg.extraMasterConf;
      mkName = id: if id == null then "postfix" else "postifx-${id}";
      mkInstance =
        id: cfg:
        let
          name = mkName id;
          mainCf = pkgs.writeText "${name}-main.cf" (mkMainCf cfg.main);
          masterCf = pkgs.writeText "${name}-master.cf" (mkMasterCf cfg.master);
        in
        lib.mkMerge [
          (
            lib.mkIf id == null {
              features.email.postfix.primary = {
                main = {
                  meta_directory = "${package}/etc/postfix";
                  command_directory = "${package}/bin";
                  sample_directory = "/var/lib/${name}";
                  newaliases_path = lib.getExe' package "newaliases";
                  mailq_path = lib.getExe' package "mailq";
                  readme_directory = false;
                  sendmail_path = lib.getExe' package "sandmail";
                  daemon_directory = "${package}/libexec/postfix";
                  manpage_directory = "${package}/share/man";
                  html_directory = "${package}/share/postfix/doc/html";
                  shlib_directory = false;
                  mail_spool_directory = false;
                  multi_instance_directories = lib.mapAttrsToList (id: _: "/var/lib/${mkName id}") cfg.secondary;
                };
                master = { };
              };
            }
          )
          (
            lib.mkIf id != null {
              main = {
                multi_instance_enable = false;
                multi_instance_name = name;
              };
              master = { };
            }
          )
          {
            main = {
              compatibility_level = package.version;
              mail_owner = "postfix";
              default_privs = "nobody";
              data_directory = "/var/lib/${name}/data";
              queue_directory = "/var/lib/${name}/queue";
            };
            master = { };
          }
          {
            environment.etc.${name}.source = "/var/lib/${name}/conf";

            systemd.services = {
              "email-postfix-${name}-instance-setup" = {
                serviceConfig.RemainAfterExit = true;
                serviceConfig.Type = "oneshot";
                script = ''
                  mkdir -p /var/lib/${name} /var/lib/${name}/queue/{pid,public,maildrop}
                  chmod 0755 /var/lib/${name}
                  chown root:root /var/lib/${name}

                  rm -rf /var/lib/${name}/conf
                  mkdir -p /var/lib/${name}/conf
                  ln -sf ${package}/etc/postfix/postfix-files /var/lib/${name}/conf/postfix-files
                  ln -sf ${mainCf} /var/lib/${name}/conf/main.cf
                  ln -sf ${masterCf} /var/lib/${name}/conf/master.cf

                  ${lib.getExe' package "postfix"} set-permissions config_directory=/var/lib/${name}/conf
                '';
              };

              "email-postfix-${name}-instance" = {
                # wantedBy = [ "multi-user.target" ];
                # wants = [
                #   "email-postfix-instance-${name}-setup.service"
                # ];
                after = [
                  "network.target"
                  "email-postfix-${name}-instance-setup.service"
                ];
                requires = [
                  "email-postfix-${name}-instance-setup.service"
                ];

                path = [ package ];

                serviceConfig = {
                  Type = "forking";
                  Restart = "always";
                  PIDFile = "/var/lib/${name}/queue/pid/master.pid";
                  ExecStart = "${lib.getExe' package "postfix"} -c /etc/${name} start";
                  ExecStop = "${lib.getExe' package "postfix"} -c /etc/${name} stop";
                  ExecReload = "${lib.getExe' package "postfix"} -c /etc/${name} reload";

                  # Hardening
                  PrivateTmp = true;
                  PrivateDevices = true;
                  ProtectSystem = "full";
                  CapabilityBoundingSet = [ "~CAP_NET_ADMIN CAP_SYS_ADMIN CAP_SYS_BOOT CAP_SYS_MODULE" ];
                  MemoryDenyWriteExecute = true;
                  ProtectKernelModules = true;
                  ProtectKernelTunables = true;
                  ProtectControlGroups = true;
                  RestrictAddressFamilies = [
                    "AF_INET"
                    "AF_INET6"
                    "AF_NETLINK"
                    "AF_UNIX"
                  ];
                  RestrictNamespaces = true;
                  RestrictRealtime = true;
                };
              };

              "email-postfix" = {
                requires = [
                  "email-postfix-${name}-instance.service"
                ];
              };
            };
          }
        ];
    in
    lib.mkMerge [
      (lib.flatten (lib.mapAttrsToList mkInstance cfg.secondary))
      (mkInstance null cfg.primary)
      {
        options.features.postfix = {
          primary = lib.mkOption {
            type = instanceType;
          };
          secondary = lib.mkOption {
            type = lib.types.attrsOf instanceType;
          };
        };

        environment.systemPackages = [
          package
        ];

        services.mail.sendmailSetuidWrapper = lib.mkIf config.services.postfix.setSendmail {
          program = "sendmail";
          source = lib.getExe' package "sendmail";
          owner = "root";
          group = "postdrop";
          setuid = false;
          setgid = true;
        };

        security.wrappers = {
          mailq = {
            program = "mailq";
            source = lib.getExe' package "mailq";
            owner = "root";
            group = "postdrop";
            setuid = false;
            setgid = true;
          };

          postqueue = {
            program = "postqueue";
            source = lib.getExe' package "postqueue";
            owner = "root";
            group = "postdrop";
            setuid = false;
            setgid = true;
          };

          postdrop = {
            program = "postdrop";
            source = lib.getExe' package "postdrop";
            owner = "root";
            group = "postdrop";
            setuid = false;
            setgid = true;
          };
        };

        users.users = {
          postfix = {
            description = "Postfix mail server user";
            isSystemUser = true;
            # uid = config.ids.uids.postfix;
            group = "postfix";
          };
        };

        users.groups = {
          postfix = { };
          postdrop = { };
        };

        systemd.services.email-postfix = {
          wantedBy = [ "multi-user.target" ];
          serviceConfig.RemainAfterExit = true;
          serviceConfig.Type = "oneshot";
          script = ''
            echo "Starting email postfix instances..."
          '';
        };
      }
    ];
}
