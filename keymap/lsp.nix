{lib, ...}: let
  mkBinding = key: "<leader>l${key}";
in {
  vim = {
    binds.whichKey.register."<leader>l" = "Language";

    lsp.mappings = lib.genAttrs [
      "goToDeclaration"
      "goToDefinition"
      "goToType"
      "listImplementations"
      "listReferences"
      "listDocumentSymbols"
      "listWorkspaceSymbols"
      "codeAction"
    ] (_: null);

    keymaps = [
      {
        key = mkBinding "d";
        mode = ["n"];
        desc = "Go to Code Definition";
        action = ":lua vim.lsp.buf.hover()<CR>";
      }
      {
        key = mkBinding "D";
        mode = ["n"];
        desc = "Go to Type Definition";
        action = ":FzfLua lsp_typedefs<CR>";
      }
      {
        key = mkBinding "r";
        mode = ["n"];
        desc = "Go to References";
        action = ":FzfLua lsp_references<CR>";
      }
      {
        key = mkBinding "a";
        mode = ["n"];
        desc = "Do Code Actions";
        action = ":FzfLua lsp_code_actions<CR>";
      }
      {
        key = mkBinding "i";
        mode = ["n"];
        desc = "Show Implementations";
        action = ":FzfLua lsp_implementations<CR>";
      }
      {
        key = mkBinding "s";
        mode = ["n"];
        desc = "Show File Symbols";
        action = ":FzfLua lsp_document_symbols<CR>";
      }
      {
        key = mkBinding "S";
        mode = ["n"];
        desc = "Show Workspace Symbols";
        action = ":FzfLua lsp_live_workspace_symbols<CR>";
      }
      {
        key = mkBinding "e";
        mode = ["n"];
        desc = "Show Code Errors";
        action = ":lua vim.diagnostic.open_float()<CR>";
      }
      {
        key = mkBinding "E";
        mode = ["n"];
        desc = "Show Workspace Errors";
        action = ":FzfLua diagnostics_workspace<CR>";
      }
      {
        key = mkBinding "t";
        mode = ["n"];
        desc = "Show Code Spelling Errors";
        action = ":FzfLua spell_suggest<CR>";
      }
      {
        key = mkBinding "n";
        mode = ["n"];
        desc = "Rename Variable";
        action = ":lua vim.lsp.buf.rename()<CR>";
      }
    ];
  };
}
