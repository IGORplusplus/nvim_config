local M = {}

local function expand_path(path)
    if path:sub(1, 1) == "~" then
	    return os.getenv("HOME") .. path:sub(2)
    end
    return path
end

local function center_in(outer, inner)
    return (outer - inner) / 2
end

local function todo_win_config()

    local width = math.min(math.floor(vim.o.columns * 0.95), 100)

    local height = math.floor(vim.o.lines * 0.8)

    return
	{
	    relative = "editor",
	    width = width,
	    height = height,
	    col = center_in(vim.o.columns, width),
	    row = center_in(vim.o.lines, height),
	    border = "none"
    }
end

local function open_floating_file(target_file)

    local expanded_path = expand_path(target_file)

    if vim.fn.filereadable(expanded_path) == 0 then
	    vim.notify("todo files does not exist at directory: " .. expanded_path, vim.log.levels.EROR)
	return
    end

    local buf = vim.fn.bufnr(expanded_path, true)

    if buf == -1 then
	buf = vim.api.nvim_create_buf(false, false)
	vim.api.nvim_buf_set_name(buf, expanded_path)
    end

    vim.bo[buf].swapfile = false

    local win = vim.api.nvim_open_win(buf, true, todo_win_config())

    vim.keymap.set("n", "<Esc>", function()
	vim.cmd("w")
	vim.api.nvim_win_close(0, true)
    end, { buffer = buf, silent = true })

    -- this makes all floating windows transparent, I don't know why I did that in here
    -- vim.cmd([[
        -- highlight NormalFloat guibg=NONE
        -- highlight FloatBorder guibg=NONE
    -- ]])
    vim.api.nvim_win_set_option(win, "winhighlight", "Normal:NormalFloat,FloatBorder:FloatBorder")
end

--[[ local function center_in(total, size)
    return math.floor((total - size) / 2)
end

local function folder_win_config()

    local width = math.min(math.floor(vim.o.columns * 0.95), 150)

    local height = math.floor(vim.o.lines * 0.85)
    return{
	relative = "editor",
	width = width,
	height = height,
	col = center_in(vim.o.columns, width),
	row = center_in(vim.o.lines, height),
	border = "single"
    }
end

local function open_notes_folder(target_folder)
    local expanded_path = expand_path(target_folder)

    -- Get buffer number (creates if not exists)
    local bufnr = vim.fn.bufnr(expanded_path, true)

    -- 1️⃣ Open floating window and store the window id
    local win_id = vim.api.nvim_open_win(bufnr, true, folder_win_config())

    -- 2️⃣ Set transparent highlights
    vim.api.nvim_win_set_option(win_id, "winhighlight", "Normal:NormalFloat,FloatBorder:FloatBorder")

    -- 3️⃣ Open Oil in that window
    require("oil").open(nil, { winid = win_id })
end ]]

function setup_user_commands(opts)

    local target_file = opts.target_file or "todo.md"
    vim.api.nvim_create_user_command("Td", function()
	    open_floating_file(target_file)
    end, {})

    --[[ local target_folder = opts.target_folder
    vim.api.nvim_create_user_command("Notes", function()
	open_notes_folder(target_folder)
    end, {}) ]]

end


M.setup = function(opts)

    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
    setup_user_commands(opts)

end


return M
