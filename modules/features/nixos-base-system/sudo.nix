{
  flake.modules.nixos.nixos-base-system = {
    security.sudo = {
      wheelNeedsPassword = true;
      extraConfig = ''
        Defaults pwfeedback
      '';
    };
  };
}
