{
  imports = [
    ./code.nix
    ./file.nix
    ./indent.nix
    ./lsp.nix
  ];
  vim = {
    globals.mapleader = " ";
  };
}
