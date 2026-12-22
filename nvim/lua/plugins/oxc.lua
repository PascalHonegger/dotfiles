local js_filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" }
local project_markers = { "pnpm-workspace.yaml", "pnpm-lock.yaml", "package.json" }

local function local_binary(name, filename)
  local root = vim.fs.root(filename, project_markers)
  local path = root and (root .. "/node_modules/.bin/" .. name)
  if path and vim.uv.fs_stat(path) then
    return path
  end
  return name
end

return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = vim.tbl_deep_extend("force", opts.formatters_by_ft or {}, {
        javascript = { "oxfmt" },
        javascriptreact = { "oxfmt" },
        typescript = { "oxfmt" },
        typescriptreact = { "oxfmt" },
        json = { "oxfmt" },
        jsonc = { "oxfmt" },
        yaml = { "oxfmt" },
      })
      opts.formatters = opts.formatters or {}
      opts.formatters.oxfmt = vim.tbl_deep_extend("force", opts.formatters.oxfmt or {}, {
        command = function(_, ctx)
          return local_binary("oxfmt", ctx.filename)
        end,
      })
    end,
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      for _, filetype in ipairs(js_filetypes) do
        opts.linters_by_ft[filetype] = { "oxlint" }
      end
      opts.linters = opts.linters or {}
      opts.linters.oxlint = vim.tbl_deep_extend("force", opts.linters.oxlint or {}, {
        cmd = function()
          return local_binary("oxlint", vim.api.nvim_buf_get_name(0))
        end,
      })
    end,
  },
}