{
  imports = [
    ./code.nix
    ./file.nix
    ./indent.nix
  ];
  vim = {
    globals.mapleader = " ";
  };
}
