-- stylua: ignore
if true then return {} end

return {
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "markdownlint-cli2", "markdown-toc" } },
}
