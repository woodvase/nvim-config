return {
  "sindrets/diffview.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
  keys = {
    { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
    { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
    { "<leader>gx", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
  },
  config = function()
    local actions = require("diffview.actions")
    require("diffview").setup({
      merge_tool = {
        layout = "diff3_horizontal",
        winbar_info = true,
      },
      keymaps = {
        merge_tool = {
          { "n", "gd", actions.conflict_choose("ours"),   { desc = "Accept ours (LOCAL)" } },
          { "n", "gt", actions.conflict_choose("theirs"), { desc = "Accept theirs (REMOTE)" } },
        },
      },
    })
  end,
}
