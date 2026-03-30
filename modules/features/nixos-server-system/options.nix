{self, ...}: {
  flake.modules.nixos.nixos-server-system =
    { lib, ... }:
    let
      sshUserType = lib.types.submodule {
        options.authorizedKeys = lib.mkOption {
          type = lib.types.listOf lib.types.str;
        };
      };
    in
    {
      imports = [
        self.modules.nixos.nixos-base-system
      ];

      options.features.system = {
        defaultGateway = {
          interface = lib.mkOption {
            type = lib.types.str;
          };
          source = {
            address = lib.mkOption {
              type = lib.types.str;
            };
            prefixLength = lib.mkOption {
              type = lib.types.str;
            };
          };
          address = lib.mkOption {
            type = lib.types.str;
          };
        };
        ssh = {
          port = lib.mkOption {
            type = lib.types.int;
          };
          users = lib.mkOption {
            type = sshUserType;
          };
          bootstrap.authorizedKeys = lib.mkOption {
            type = lib.types.listOf lib.types.str;
          };
        };
        disk = {
          device = lib.mkOption {
            type = lib.types.str;
          };
        };
      };
    };
}
