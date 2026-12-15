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
  };
}
