return {
  "hat0uma/csvview.nvim",
  ft = { "csv", "tsv" },
  config = function()
    require("csvview").setup {
      view = {
        display_mode = "border",
      },
    }

    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "csv", "tsv" },
      command = "CsvViewEnable",
    })

    local map = vim.keymap.set
    map("n", "<leader>cv", "<cmd>CsvViewToggle<CR>", { desc = "CSV View Toggle" })
  end,
}
