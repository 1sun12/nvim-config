-- C# autocomplete (Space Engineers scripts). Server: roslyn-language-server from ~/.dotnet/tools
return {
  { "seblyng/roslyn.nvim", ft = "cs", opts = {} },
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "c_sharp" } } },
}
