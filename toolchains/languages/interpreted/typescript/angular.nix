{
  vim = {
    languages.angular = {
      enable = true;
      treesitter.enable = true;
      format.enable = false;
      lsp.enable = true;
    };

    formatter.conform-nvim.setupOpts.formatters_by_ft = {
      htmlangular = ["prettier"];
    };
  };
}
