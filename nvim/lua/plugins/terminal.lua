local terminals = {}

local function current_dir()
  local name = vim.api.nvim_buf_get_name(0)
  if name ~= "" and vim.bo.buftype == "" then
    local stat = vim.uv.fs_stat(name)
    if stat then
      return stat.type == "directory" and name or vim.fs.dirname(name)
    end

    local dir = vim.fs.dirname(name)
    if vim.uv.fs_stat(dir) then
      return dir
    end
  end

  return vim.fn.getcwd(0)
end

local function toggle_terminal_here(direction)
  return function()
    local dir = current_dir()
    local key = direction .. ":" .. dir

    terminals[key] = terminals[key] or require("toggleterm.terminal").Terminal:new({
      direction = direction,
      dir = dir,
      hidden = true,
    })

    terminals[key]:toggle()
  end
end

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec" },
    keys = {
      { "<C-/>", toggle_terminal_here("horizontal"), mode = { "n", "t" }, desc = "Toggle Terminal Here" },
      { "<C-_>", toggle_terminal_here("horizontal"), mode = { "n", "t" }, desc = "which_key_ignore" },
      { "<leader>tt", toggle_terminal_here("horizontal"), desc = "Terminal Here" },
      { "<leader>tf", toggle_terminal_here("float"), desc = "Float Terminal Here" },
      { "<leader>tv", toggle_terminal_here("vertical"), desc = "Vertical Terminal Here" },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        end
        if term.direction == "vertical" then
          return math.floor(vim.o.columns * 0.4)
        end
      end,
      open_mapping = nil,
      hide_numbers = true,
      shade_terminals = true,
      start_in_insert = true,
      insert_mappings = false,
      terminal_mappings = true,
      persist_size = true,
      persist_mode = true,
      close_on_exit = true,
      direction = "horizontal",
      float_opts = {
        border = "rounded",
      },
    },
  },
}
