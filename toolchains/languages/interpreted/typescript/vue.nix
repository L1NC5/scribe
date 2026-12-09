{
  vim = {
    languages.vue = {
      enable = true;
      format.enable = false;
      lsp.enable = true;
      treesitter.enable = true;
    };
    formatter.conform-nvim.setupOpts.formatters_by_ft = {
      vue = ["lsp"];
    };
  };
}
