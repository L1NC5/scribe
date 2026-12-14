{
  imports = [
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
    diagnostics = {
      enable = true;
      config.virtual_text = true;
    };
  };
}
