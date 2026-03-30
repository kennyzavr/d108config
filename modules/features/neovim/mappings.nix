{
  flake.modules.nvf.neovim = {
    config.vim = {
      globals.mapleader = ",";
      globals.localleader = " ";

      debugger.nvim-dap.mappings = {
        continue = "<leader>dc";
        goDown = "<leader>dvi";
        goUp = "<leader>dvo";
        hover = "<leader>dh";
        restart = "<leader>dR";
        runLast = "<leader>d.";
        runToCursor = "<leader>dgc";
        stepBack = "<leader>dgk";
        stepInto = "<leader>dgi";
        stepOut = "<leader>dgo";
        stepOver = "<leader>dgj";
        terminate = "<leader>dq";
        toggleBreakpoint = "<leader>db";
        toggleDapUI = "<leader>du";
        toggleRepl = "<leader>dr";
      };

      lsp.mappings = {
        addWorkspaceFolder = "<leader>lwa";
        removeWorkspaceFolder = "<leader>lwr";
        listWorkspaceFolders = "<leader>lwl";
        listWorkspaceSymbols = "<leader>lws";
        codeAction = "<leader>la";
        documentHighlight = "<leader>lH";
        format = "<leader>lf";
        toggleFormatOnSave = "<leader>ltf";
        goToDeclaration = "<leader>lgD";
        goToDefinition = "<leader>lgd";
        goToType = "<leader>lgt";
        listImplementations = "<leader>lgi";
        listReferences = "<leader>lgr";
        listDocumentSymbols = "<leader>lS";
        openDiagnosticFloat = "<leader>le";
        nextDiagnostic = "<leader>lgn";
        previousDiagnostic = "<leader>lgp";
        hover = "<leader>lh";
        renameSymbol = "<leader>ln";
        signatureHelp = "<leader>ls";
      };

      maps.normal."<leader>ltd" = {
        action = ":lua if vim.diagnostic.config().virtual_lines then vim.diagnostic.config({virtual_lines = false, virtual_text = true}) else vim.diagnostic.config({virtual_lines = true, virtual_text = false}) end<CR>";
        silent = true;
        desc = "Switch diagnostics show mode (Lines/Text)";
      };

      lsp.trouble.mappings = {
        documentDiagnostics = "<leader>ld";
        locList = "<leader>xl";
        lspReferences = "<leader>lr";
        quickfix = "<leader>xq";
        symbols = "<leader>xs";
        workspaceDiagnostics = "<leader>lwd";
      };

      lsp.nvim-docs-view.mappings = {
        viewToggle = "<leader>lvt";
        viewUpdate = "<leader>lvu";
      };

      autocomplete.blink-cmp.mappings = {
        complete = "<C-Space>";
        close = "<C-e>";
        confirm = "<C-y>";
        next = "<C-n>";
        previous = "<C-p>";
        scrollDocsDown = "<C-f>";
        scrollDocsUp = "<C-b>";
      };

      maps.normal."<leader>ee" = {
        action = ":Neotree toggle<CR>";
        silent = true;
        desc = "Toggle Neotree";
      };
      maps.normal."<leader>er" = {
        action = ":Neotree reveal<CR>";
        silent = true;
        desc = "Reveial file in Neotree";
      };
      maps.normal."<leader>ef" = {
        action = ":Neotree focus<CR>";
        silent = true;
        desc = "Focus Neotree";
      };
      maps.normal."<leader>eg" = {
        action = ":Neotree git_status<CR>";
        silent = true;
        desc = "Neotree git status";
      };
      maps.normal."<leader>eb" = {
        action = ":Neotree buffers<CR>";
        silent = true;
        desc = "Neotree buffers";
      };

      comments.comment-nvim.mappings = {
        toggleCurrentBlock = "gbc";
        toggleSelectedBlock = "gb";
        toggleOpLeaderBlock = "gb";
        toggleCurrentLine = "gcc";
        toggleOpLeaderLine = "gc";
      };

      telescope.mappings = {
        buffers = "<leader>fb";
        diagnostics = "<leader>fld";
        findFiles = "<leader>ff";
        findProjects = null;
        gitBranches = "<leader>fvb";
        gitBufferCommits = "<leader>fvcb";
        gitCommits = "<leader>fvcw";
        gitFiles = "<leader>fvf";
        gitStash = "<leader>fvx";
        gitStatus = "<leader>fvs";
        helpTags = "<leader>fh";
        liveGrep = "<leader>fg";
        lspDefinitions = "<leader>flD";
        lspDocumentSymbols = "<leader>flsb";
        lspImplementations = "<leader>fli";
        lspReferences = "<leader>flr";
        lspTypeDefinitions = "<leader>flt";
        lspWorkspaceSymbols = "<leader>flsw";
        open = "ft";
        resume = "fr";
        treesitter = "fs";
      };

      notes.todo-comments.mappings = {
        quickFix = "<leader>tdq";
        trouble = "<leader>tdt";
        telescope = "<leader>tds";
      };

      git.gitsigns.mappings = {
        blameLine = "<leader>hb";
        diffProject = "<leader>hD";
        diffThis = "<leader>hd";
        nextHunk = "]c";
        previousHunk = "[c";
        previewHunk = "<leader>hP";
        resetBuffer = null;
        resetHunk = null;
        stageBuffer = "<leader>hS";
        stageHunk = "<leader>hs";
        toggleBlame = "<leader>htb";
        toggleDeleted = "<leader>htd";
        undoStageHunk = "<leader>hu";
      };

      utility.motion.hop.mappings = {
        hop = "<leader>m";
      };

      utility.motion.leap.mappings = {
        leapForwardTill = "sx";
        leapBackwardTill = "sX";
        leapForwardTo = "ss";
        leapBackwardTo = "sS";
        leapFromWindow = "gs";
      };
    };
  };
}
