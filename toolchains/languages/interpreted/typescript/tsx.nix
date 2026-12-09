{
  vim = {
    languages.tsx = {
      enable = true;
      treesitter.enable = true;
      format.enable = false;
      lsp.enable = true;
    };

    formatter.conform-nvim.setupOpts.formatters_by_ft = {
      javascriptreact = ["lsp" "prettier"];
      typescriptreact = ["lsp" "prettier"];
    };
  };
}
