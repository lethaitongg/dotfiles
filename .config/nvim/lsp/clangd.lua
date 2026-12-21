return {
  cmd = {
    "clangd",
  },
  filetypes = {'c', 'cpp'},
  on_attach = function(client, _)
    client.server_capabilities.semanticTokensProvider = nil
  end,
}
