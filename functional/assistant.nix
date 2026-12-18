{pkgs, ...}: let
  mkAssistantBinding = key: "<leader>a${key}";
in {
  vim = {
    extraPackages = [pkgs.sqlite];
    assistant = {
      copilot.enable = true;
      codecompanion-nvim = {
        enable = true;
        setupOpts = {
          display = {
            action_palette = {
              provider = "default";
            };
          };
        };
      };
    };
    keymaps = [
      {
        key = mkAssistantBinding "c";
        mode = ["n"];
        desc = "Open Assistant Chat";
        action = ":CodeCompanionChat<CR>";
      }
      {
        key = mkAssistantBinding "a";
        mode = ["n"];
        desc = "Open Assistant Actions";
        action = ":CodeCompanionAction<CR>";
      }
    ];
  };
}
