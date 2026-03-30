{
  self,
  ...
}:
{
  flake.modules.nixos.calcium-system = {
    imports = [ self.modules.nixos.nixos-server-system ];

    features.system = {
      hostname = "calcium";
      users.kennyzavr = {
        home = self.modules.homeManager.calcium-kennyzavr;
        isAdmin = true;
      };
      defaultGateway = {
        interface = "eth0";
        address = "194.87.213.1";
        source = {
          address = "194.87.213.161";
          prefixLength = 24;
        };
      };
      ssh = {
        port = 24241;
        users.kennyzavr.authorizedKeys = [ ];
        bootstrap.authorizedKeys = [];
      };
      disk.device = "sda";
    };

    time.timeZone = "Asia/Novosibirsk";

  };

}
