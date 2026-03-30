{
  flake.modules.nvf.neovim =
    { lib, ... }:
    {
      config.vim = {
        debugger.nvim-dap = {
          enable = true;
          ui.enable = true;
        };

        lsp = {
          enable = true;

          formatOnSave = false;
          inlayHints.enable = true;
          lightbulb.enable = true;
          trouble.enable = true;
          nvim-docs-view.enable = true;
        };

        languages = {
          enableFormat = true;
          enableTreesitter = true;
          enableExtraDiagnostics = true;

          bash.enable = true;
          css.enable = true;
          html.enable = true;
          java.enable = true;
          json.enable = true;
          lua.enable = true;
          markdown.enable = true;
          nix.enable = true;
          python.enable = true;
          rust.enable = true;
          sql.enable = true;
        };

        diagnostics = {
          enable = true;
          config = {
            signs.text = lib.generators.mkLuaInline ''
              {
                [vim.diagnostic.severity.ERROR] = "󰅚 ",
                [vim.diagnostic.severity.WARN] = "󰀪 ",
              }
            '';
            underline = true;
            virtual_lines = true;
            virtual_text = false;
          };
        };

        autocomplete.blink-cmp = {
          enable = true;

          setupOpts.fuzzy.implementation = "rust";

          sourcePlugins.emoji.enable = true;
          sourcePlugins.ripgrep.enable = true;
        };

        snippets.luasnip = {
          enable = true;
        };
      };
    };
}
