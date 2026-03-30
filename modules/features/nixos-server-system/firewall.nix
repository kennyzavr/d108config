{
  flake.modules.nixos.nixos-server-system = {
    networking.firewall.enable = true;
    networking.firewall.backend = "iptables";
  };
}
