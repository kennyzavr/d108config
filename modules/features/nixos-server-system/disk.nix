{ inputs, ... }:
{
  flake.modules.nixos.nixos-server-system =
    { config, ... }:
    let
      inherit (config.features.system) disk;
    in
    {
      imports = [
        inputs.disko.nixosModules.disko
      ];

      disko.devices = {
        disk.${disk.device} = {
          type = "disk";
          device = "/dev/${disk.device}";
          content = {
            type = "gpt";
            partitions = {
              ESP = {
                size = "500M";
                type = "EF00";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "umask=0077" ];
                };
              };
              luks = {
                size = "100%";
                content = {
                  type = "luks";
                  name = "crypted";
                  askPassword = true;
                  content = {
                    type = "filesystem";
                    format = "ext4";
                    mountpoint = "/";
                  };
                };
              };
            };
          };
        };
      };
    };
}
