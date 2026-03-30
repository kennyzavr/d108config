{
  flake.modules.nvf.neovim =
    { lib, ... }:
    {
      config.vim = {
        notify = {
          nvim-notify.enable = true;
        };

        ui = {
          borders.enable = true;
          noice.enable = true;
          colorizer.enable = true;
          illuminate.enable = true;
          breadcrumbs = {
            enable = true;
            navbuddy.enable = true;
          };
          smartcolumn = {
            enable = true;
            setupOpts.column = "100";
            setupOpts.custom_colorcolumn = {
              nix = "110";
              java = "130";
            };
          };
          fastaction.enable = true;
        };

        visuals = {
          nvim-scrollbar.enable = true;
          nvim-web-devicons.enable = true;
          nvim-cursorline.enable = true;
          cinnamon-nvim.enable = true;
          fidget-nvim.enable = true;
          highlight-undo.enable = true;
        };

        treesitter = {
          enable = lib.mkDefault true;
          context.enable = true;
          highlight.enable = true;
        };

        statusline = {
          lualine = {
            enable = true;
            theme = lib.mkBefore "gruvbox";
          };
        };

        theme = {
          enable = lib.mkBefore true;
          name = lib.mkBefore "gruvbox";
          style = lib.mkBefore "dark";
          transparent = lib.mkBefore false;
        };
      };
    };
}
