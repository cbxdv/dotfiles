local M = {}

local file = vim.fn.stdpath("state") .. "/colorscheme"

function M.save(name)
    vim.fn.writefile({ name }, file)
end

function M.load()
    local ok, lines = pcall(vim.fn.readfile, file)
    local name = ok and lines[1] or "tokyonight"
    if not pcall(vim.cmd.colorscheme, name) then
        vim.cmd.colorscheme("habamax")
    end
end

return M
