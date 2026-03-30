{ self, ... }:
{
  flake.modules.nixos.lithium-system = {
    imports = [
      self.modules.nixos.nixos-desktop-system
    ];

    features.system = {
      hostname = "lithium";
      users.kennyzavr = {
        home = self.modules.homeManager.lithium-kennyzavr;
        isAdmin = true;
      };
    };

    time.timeZone = "Asia/Novosibirsk";

    boot.loader.limine.extraEntries = ''
      /Windows
        protocol: efi
        path: uuid(4ac2ffe5-8d4a-4f07-8a97-cfc9b798a59d):/efi/Microsoft/Boot/bootmgfw.efi
    '';

    services.getty = {
      autologinUser = "kennyzavr";
      autologinOnce = true;
    };
  };
}
