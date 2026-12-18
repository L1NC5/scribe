{
  imports = [
    ./cmdline.nix
    ./icons.nix
    ./indent.nix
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

    diagnostics = {
      enable = true;
      config.virtual_text = true;
    };
  };
}
