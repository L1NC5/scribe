{
  imports = [
    ./angular.nix
    ./tsx.nix
    ./vue.nix
  ];
  vim = {
    languages = {
      typescript = {
        enable = true;
        treesitter.enable = true;
        format.enable = false;
        lsp = {
          enable = true;
          servers = [
            "typescript-language-server"
            # "typescript-go" NOTE: still got some bugs
          ];
        };
      };
    };

    formatter.conform-nvim.setupOpts.formatters_by_ft = {
      javascript = ["lsp" "prettier"];
      typescript = ["lsp" "prettier"];
    };
  };
}
