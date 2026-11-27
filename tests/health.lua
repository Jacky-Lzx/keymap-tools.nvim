vim.opt.rtp:prepend(vim.fn.getcwd())
local reports = {}
for _, kind in ipairs({ "start", "ok", "warn", "info", "error" }) do
  vim.health[kind] = function(message)
    reports[#reports + 1] = { kind, message }
  end
end
require("keymap_tools.health").check()
local version = require("base_tools").version
assert(#reports == 2 and vim.deep_equal(reports[2], { "ok", "base-tools.nvim " .. version .. " is compatible." }))
assert(not package.loaded.keymap_tools and not package.loaded.selection_tools)
print("Keymap health: compact checks without optional-provider initialization passed")
