{
  imports = [
    ./code.nix
    ./file.nix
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
