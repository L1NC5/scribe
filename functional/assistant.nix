{pkgs, ...}:
# let
#   mkAssistantBinding = key: "<leader>a${key}";
# in
{
  vim = {
    extraPackages = [pkgs.sqlite];
    assistant = {
      copilot.enable = true;
      # avante-nvim = {
      #   enable = true;
      #   setupOpts = {
      #     provider = "copilot";
      #   };
      # };
    };
    keymaps = [
    ];
  };
}
