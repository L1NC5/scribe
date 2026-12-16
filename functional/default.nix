{
  imports = [
    ./arrow.nix
    ./assistant.nix
    ./autocomplete.nix
    ./clipboard.nix
    ./flash.nix
    ./folding.nix
    ./formatter.nix
    ./git.nix
    ./search.nix
    ./tabs.nix
    ./tree.nix
  ];
  vim.mini = {
    ai.enable = true;
    comment.enable = true;
    move.enable = true;
    pairs.enable = true;
  };
}
