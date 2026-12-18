{
  imports = [
    ./code.nix
    ./indent.nix
    ./lsp.nix
    ./toggles.nix
  ];
  vim = {
    globals.mapleader = " ";
    binds.whichKey.register = {
      "<leader>a" = "Assistant";
      "<leader>f" = "File";
      "<leader>g" = "Git";
    };
  };
}
