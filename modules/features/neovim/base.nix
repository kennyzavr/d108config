{
  flake.modules.nvf.neovim =
    { pkgs, ... }:
    {
      config.vim = {
        viAlias = true;
        vimAlias = true;
        debugMode = {
          enable = false;
          level = 16;
          logFile = "/tmp/nvim.log";
        };

        clipboard = {
          enable = true;
          registers = "unnamedplus";
          providers.wl-copy.enable = true;
        };

        telescope = {
          enable = true;
        };

        git = {
          enable = true;
          gitsigns.enable = true;
          gitsigns.codeActions.enable = false;
        };

        filetree.neo-tree = {
          enable = true;
          setupOpts = {
            filesystem = {
              group_empty_dirs = true;
              follow_current_file = {
                enabled = true;
              };
            };
          };
        };

        extraPackages = [
          pkgs.ripgrep
        ];
      };
    };
}
