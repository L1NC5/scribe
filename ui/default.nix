{
  imports = [
    ./cmdline.nix
    ./icons.nix
    ./indent.nix
    ./inline-diagnostic.nix
    ./keylist.nix
    ./notifications.nix
    ./popups.nix
    ./snacks.nix
    ./statusline.nix
    ./theme.nix
  ];

  vim = {
    lineNumberMode = "relNumber";
    options.fillchars = "eob: ";
  };
}
