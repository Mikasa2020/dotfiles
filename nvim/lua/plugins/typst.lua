local typst_watch_jobs = {}

local function executable(name)
  return vim.fn.executable(name) == 1
end

local function pdf_viewer()
  if executable("zathura") then
    return "zathura"
  end
  if executable("sioyek") then
    return "sioyek"
  end
end

local function current_pdf()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    return nil, nil
  end

  local pdf = vim.fn.fnamemodify(file, ":r") .. ".pdf"
  return file, pdf
end

local function stop_typst_watch(bufnr, quiet)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  local job = typst_watch_jobs[bufnr]

  if job then
    vim.fn.jobstop(job)
    typst_watch_jobs[bufnr] = nil
    if not quiet then
      vim.notify("Typst PDF watch stopped")
    end
  elseif not quiet then
    vim.notify("No Typst PDF watch running for this buffer", vim.log.levels.WARN)
  end
end

local function start_typst_pdf_preview()
  if not executable("typst") then
    vim.notify("typst executable not found", vim.log.levels.ERROR)
    return
  end

  local viewer = pdf_viewer()
  if not viewer then
    vim.notify("Install sioyek or zathura to preview Typst PDFs", vim.log.levels.ERROR)
    return
  end

  local file, pdf = current_pdf()
  if not file then
    vim.notify("Save this Typst buffer before previewing", vim.log.levels.WARN)
    return
  end

  local bufnr = vim.api.nvim_get_current_buf()
  stop_typst_watch(bufnr, true)

  local cwd = vim.fn.fnamemodify(file, ":p:h")
  typst_watch_jobs[bufnr] = vim.fn.jobstart({ "typst", "watch", file, pdf }, {
    cwd = cwd,
    stdout_buffered = false,
    stderr_buffered = false,
    on_exit = function(_, code)
      typst_watch_jobs[bufnr] = nil
      if code ~= 0 and code ~= 143 then
        vim.schedule(function()
          vim.notify("typst watch exited with code " .. code, vim.log.levels.WARN)
        end)
      end
    end,
  })

  vim.defer_fn(function()
    vim.fn.jobstart({ viewer, pdf }, { detach = true })
  end, 300)

  vim.notify("Typst PDF preview started with " .. viewer)
end

return {
  {
    "LazyVim/LazyVim",
    keys = {
      { "<leader>cv", start_typst_pdf_preview, ft = "typst", desc = "Typst PDF Preview" },
      {
        "<leader>cV",
        function()
          stop_typst_watch()
        end,
        ft = "typst",
        desc = "Stop Typst PDF Preview",
      },
    },
  },
}
