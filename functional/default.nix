{
  imports = [
    ./arrow.nix
    ./autocomplete.nix
    ./clipboard.nix
    ./flash.nix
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
