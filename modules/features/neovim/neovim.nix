{
  withSystem,
  inputs,
  self,
  ...
}:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.neovim =
        (inputs.nvf.lib.neovimConfiguration {
          inherit pkgs;
          modules = [
            inputs.self.modules.nvf.neovim
          ];
        }).neovim;
    };

  flake.modules.nixos.neovim =
    { pkgs, ... }:
    {
      environment.sessionVariables."EDITOR" = "nvim";
      environment.sessionVariables."VISUAL" = "nvim";
      environment.sessionVariables."SOPS_EDITOR" = "nvim";
      environment.sessionVariables."NIX_EDITOR" = "nvim";

      environment.systemPackages = [
        (withSystem pkgs.stdenv.hostPlatform.system ({ self', ... }: self'.packages.neovim))
      ];

      home-manager.sharedModules = [
        self.modules.homeManager.neovim
      ];
    };

  flake.modules.homeManager.neovim =
    { pkgs, ... }:
    {
      # imports = [
      #   # inputs.self.modules.homeManager.stylix
      # ];
      #
      # stylix.targets.nvf.enable = true;

      home.sessionVariables."EDITOR" = "nvim";
      home.sessionVariables."VISUAL" = "nvim";
      home.sessionVariables."SOPS_EDITOR" = "nvim";
      home.sessionVariables."NIX_EDITOR" = "nvim";
    };
}
